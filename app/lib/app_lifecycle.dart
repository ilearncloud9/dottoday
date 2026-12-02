import 'dart:async';

import 'package:dottoday/core/clock/clock_provider.dart';
import 'package:dottoday/core/failures/result.dart';
import 'package:dottoday/core/logging/logger_provider.dart';
import 'package:dottoday/core/router/app_routes.dart';
import 'package:dottoday/core/router/router_provider.dart';
import 'package:dottoday/data/backup/backup_providers.dart';
import 'package:dottoday/data/calendar/calendar_providers.dart';
import 'package:dottoday/data/calendar/cloud_calendar_providers.dart';
import 'package:dottoday/data/db/database_providers.dart';
import 'package:dottoday/data/intents/intent_providers.dart';
import 'package:dottoday/data/intents/intent_queue_channel.dart';
import 'package:dottoday/data/live_activity/live_activity_dismissed.dart';
import 'package:dottoday/data/notifications/health_providers.dart';
import 'package:dottoday/data/notifications/permission_providers.dart';
import 'package:dottoday/data/owners/deletion_seal.dart';
import 'package:dottoday/data/owners/owner_switch.dart';
import 'package:dottoday/data/profile/profile_providers.dart';
import 'package:dottoday/data/refresh/refresh_providers.dart';
import 'package:dottoday/data/snapshot/snapshot_providers.dart';
import 'package:dottoday/data/speech/speech_providers.dart';
import 'package:dottoday/data/sync/sync_providers.dart';
import 'package:dottoday/data/system/system_events.dart';
import 'package:dottoday/data/thinking/thinking_providers.dart';
import 'package:dottoday/data/trash/trash_providers.dart';
import 'package:dottoday/data/wake_up/wake_up_providers.dart';
import 'package:dottoday/data/widgets/mac_menu_actions.dart';
import 'package:dottoday/data/widgets/mac_status_item_sink.dart';
import 'package:dottoday/domain/notifications/task_alarm.dart';
import 'package:dottoday/domain/time/housekeeping_due.dart';
import 'package:dottoday/features/timeline/alarm/task_alarm_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:timezone/timezone.dart' as tz;

/// Housekeeping on app start and on every resume (docs/09 M3.2, M2.3–M2.5):
/// ensure the local profile, take the daily backup if due, purge expired
/// Trash, apply queued intents (M9.2) and alarm events (M17.3), then the daily refresh: roll repeats forward and re-plan OS
/// notifications (M5.2), arm the Wind Down snapshot (M9.1), then bring
/// calendar events in (device M7.2,
/// Google/Microsoft M7.4). Each step is idempotent and runs
/// after the first frame, so it never delays the UI; failures are logged
/// and the next start/resume repairs them.
Future<void> runHousekeeping(WidgetRef ref) async {
  final logger = ref.read(loggerProvider);
  try {
    final profile = await ref.read(localProfileProvider.future);
    final backup = await ref
        .read(backupServiceProvider)
        .runDailyIfDue(profile.id);
    if (backup case Err(:final failure)) {
      logger.warn('housekeeping.backup_failed', error: failure);
    }
    final purge = await ref.read(trashServiceProvider).purgeExpired(profile.id);
    if (purge case Err(:final failure)) {
      logger.warn('housekeeping.purge_failed', error: failure);
    }
    // What widgets, controls and notifications queued while the app was
    // closed, before the refresh redraws everything (M9.2).
    await _drainQueue(ref);
    // What the Wake Up alarm did with the app closed, before Today asks
    // whether the Wake Up card opens (docs/15 §3, M17.3).
    await _drainAlarmEvents(ref);
    if (profile.settings.wakeUpAlarm) await _askForAlarms(ref);
    await ref.read(dailyRefreshProvider).run(profile.id);
    await ref.read(windDownSnapshotProvider).arm(profile.id);
    await ref.read(calendarActionsProvider).importEvents();
  } on Object catch (e, st) {
    logger.error('housekeeping.failed', error: e, stackTrace: st);
  }
}

// Alarm events that can't be read must not hold up the refresh either.
Future<void> _drainAlarmEvents(WidgetRef ref) async {
  try {
    final mission = await ref.read(alarmEventsDrainProvider.notifier).run();
    // iOS's Stop opened a mission (docs/15 §8): show it. Choices made on
    // task alarms wait for the next open, so nothing covers the mission.
    if (mission != null) {
      ref.read(routerProvider).go(mission);
      return;
    }
    await _openTaskAlarmCard(ref);
  } on Object catch (e, st) {
    ref
        .read(loggerProvider)
        .error('wake_up.drain_failed', error: e, stackTrace: st);
  }
}

// A choice made on a task alarm (ED-526): iPhone's Stop opens Today with
// the card over it; Android's Start now and Not today are carried out over
// Today. The page's test (ED-530) stays where it is, so its "Did it ring?"
// follows. The choices are taken from the phone only once the navigator is
// up (at a cold start it may not be yet), so none is lost (M21.4 part 5).
// Only the last choice opens anything.
Future<void> _openTaskAlarmCard(WidgetRef ref) async {
  final router = ref.read(routerProvider);
  final context = await _navigatorContext(router);
  if (context == null) return;
  final events = await ref.read(alarmGatewayProvider).drainTaskAlarmEvents();
  if (events.isEmpty || !context.mounted) return;
  final last = events.last;
  if (last.occurrenceId != TaskAlarm.testOccurrenceId) {
    router.go(AppRoutes.today);
    await WidgetsBinding.instance.endOfFrame;
  }
  // Earlier Not todays are carried out too; only the last opens anything.
  for (final e in events.take(events.length - 1)) {
    if (e.kind != TaskAlarmEventKind.notToday || !context.mounted) continue;
    await carryOutTaskAlarmEvent(context, e);
  }
  if (context.mounted) await carryOutTaskAlarmEvent(context, last);
}

// The root navigator's overlay, waiting a few frames for it at a cold
// start; each wait asks for a frame, so none depends on another redraw.
Future<BuildContext?> _navigatorContext(GoRouter router) async {
  for (var i = 0; i < 20; i++) {
    final context =
        router.routerDelegate.navigatorKey.currentState?.overlay?.context;
    if (context != null) return context;
    await WidgetsBinding.instance.endOfFrame;
  }
  return null;
}

// Wake Up switched on elsewhere (another device, before an update to iOS
// 26): this phone asks for alarms once, or it would ring as a notification
// that Silent and Focus quiet (docs/15 §2). Never holds up the refresh.
Future<void> _askForAlarms(WidgetRef ref) async {
  try {
    await ref.read(alarmGatewayProvider).requestAuthorization(promptOnly: true);
    ref.invalidate(alarmCapabilitiesNowProvider);
  } on Object catch (e, st) {
    ref
        .read(loggerProvider)
        .error('wake_up.ask_failed', error: e, stackTrace: st);
  }
}

// A queue that can't be read must not hold up the refresh. The owner the
// surfaces stamp is published again first: after a restart, or a change
// of owner an app kill interrupted, it names the owner shown (CR-160 I7).
Future<void> _drainQueue(WidgetRef ref) async {
  try {
    await ref.read(ownerSwitchProvider).publishShownOwner();
    await ref.read(actionQueueDrainerProvider).drain();
  } on Object catch (e, st) {
    ref
        .read(loggerProvider)
        .error('intent.drain_failed', error: e, stackTrace: st);
  }
}

Future<void> _clearDeletionSeals(WidgetRef ref) async {
  try {
    await clearDeletionSeals(ref.read(appDatabaseProvider));
  } on Object catch (e, st) {
    ref
        .read(loggerProvider)
        .error('account.unseal_failed', error: e, stackTrace: st);
  }
}

/// Runs [runHousekeeping] after the first frame, on each resume, when the
/// OS says the Mac woke or the clock or zone changed, and at the moment the
/// next run is due while the app stays open ([housekeepingDueUtc]: local
/// midnight or the daily backup). Nothing runs on a polling period
/// (docs/04 §4 "Triggers"). Device calendar changes import their events.
class AppLifecycleScope extends ConsumerStatefulWidget {
  const AppLifecycleScope({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<AppLifecycleScope> createState() => _AppLifecycleScopeState();
}

class _AppLifecycleScopeState extends ConsumerState<AppLifecycleScope>
    with WidgetsBindingObserver {
  /// The next due run, re-armed after every run (a Mac or browser window
  /// can stay open for days without a resume, M5.2).
  Timer? _due;
  StreamSubscription<SystemEvent>? _events;
  var _running = false;
  var _again = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // A widget or Siri queued an action while the app is open (M9.2).
    listenForQueuedIntents(() => _drainQueue(ref));
    // Done / +15 from the Mac menu bar (M9.6).
    if (MacStatusItemSink.supported) {
      listenForMenuBarActions(ref.read(dotIntentsProvider));
    }
    _events = ref.read(systemEventsProvider).events.listen(_onSystemEvent);
    // Another owner is shown (CR-160 I7): the due run was armed for the old
    // owner's day and zone; run for the new one and re-arm from it.
    ref.listenManual(ownerEpochProvider, (_, _) => unawaited(_housekeep()));
    // A deletion seal a crash left: none can be running at launch (CR-160
    // §4). Before the first frame's housekeeping saves anything.
    final unsealed = _clearDeletionSeals(ref);
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => unawaited(unsealed.then((_) => _housekeep())),
    );
  }

  void _onSystemEvent(SystemEvent event) {
    switch (event) {
      // Timers may have slept through their moment, or the day moved.
      case SystemEvent.wake || SystemEvent.clock:
        ref.invalidate(currentDeviceZoneProvider);
        unawaited(_housekeep());
      case SystemEvent.calendar:
        ref.read(calendarActionsProvider).deviceCalendarChanged();
    }
  }

  /// One run at a time (a resume and a wake can coincide; one asked for
  /// meanwhile runs once after), then the next due run is armed.
  Future<void> _housekeep() async {
    if (_running) {
      _again = true;
      return;
    }
    _running = true;
    try {
      do {
        _again = false;
        await runHousekeeping(ref);
      } while (_again && mounted);
      if (mounted) await _armNext();
    } finally {
      _running = false;
    }
  }

  Future<void> _armNext() async {
    try {
      final profile = await ref.read(localProfileProvider.future);
      final backupDue = await ref
          .read(backupServiceProvider)
          .nextDailyDueUtc(profile.id);
      if (!mounted) return;
      final now = ref.read(clockProvider).nowUtc();
      final at = housekeepingDueUtc(
        location: tz.getLocation(profile.tzId),
        nowUtc: now,
        backupDueUtc: backupDue,
      );
      _due?.cancel();
      _due = Timer(at.difference(now), () => unawaited(_housekeep()));
    } on Object catch (e, st) {
      // The next start, resume or OS event arms it again.
      ref
          .read(loggerProvider)
          .error('housekeeping.arm_failed', error: e, stackTrace: st);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    // Back from the system settings: what the OS allows may have changed;
    // back from a flight: the zone may have (M5.9).
    ref
      ..invalidate(notificationPermissionStateProvider)
      ..invalidate(calendarPermissionStateProvider)
      // Back from connecting a Google/Microsoft account (M7.4).
      ..invalidate(cloudAccountsProvider)
      ..invalidate(exactAlarmsAllowedProvider)
      // The full-screen intent re-allowed for the Wake Up alarm (M17.1).
      ..invalidate(alarmCapabilitiesNowProvider)
      ..invalidate(powerStateProvider)
      ..invalidate(mutedSoundsProvider)
      ..invalidate(currentDeviceZoneProvider)
      // Android's live dot swiped away while the app was away (R-13).
      ..invalidate(liveActivityDismissedProvider)
      // Apple Intelligence switched on, Gemini Nano downloaded (M14.2).
      ..invalidate(thinkingStatusProvider)
      // The microphone switched on in Settings (M14.5).
      ..invalidate(speechAvailabilityProvider);
    unawaited(_housekeep());
    // Back in the foreground: catch up with other devices (docs/04 §4).
    unawaited(ref.read(syncServiceProvider).syncNow());
  }

  @override
  void dispose() {
    _due?.cancel();
    unawaited(_events?.cancel());
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
