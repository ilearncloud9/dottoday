import 'package:dottoday/core/clock/clock.dart';
import 'package:dottoday/data/devices/device_reporter.dart';
import 'package:dottoday/data/notifications/task_alarm_arming.dart';
import 'package:dottoday/data/notifications/wake_up_arming.dart';
import 'package:dottoday/data/wake_up/wake_up_providers.dart';
import 'package:dottoday/domain/entities/alert.dart';
import 'package:dottoday/domain/entities/occurrence.dart';
import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/domain/entities/subtask.dart';
import 'package:dottoday/domain/notifications/notification_gateway.dart';
import 'package:dottoday/domain/notifications/notification_planner.dart';
import 'package:dottoday/domain/notifications/planned_notification.dart';
import 'package:dottoday/domain/repositories/occurrence_repository.dart';
import 'package:dottoday/domain/repositories/series_repository.dart';
import 'package:dottoday/domain/repositories/settings_repository.dart';
import 'package:dottoday/domain/repositories/subtask_repository.dart';
import 'package:dottoday/domain/repositories/wake_up_day_repository.dart';
import 'package:dottoday/domain/scheduling/start_nudge.dart';

/// Reconciles the OS pending notifications with the database: plan the
/// desired set, diff against what is pending, apply only the delta, so each
/// alert is scheduled exactly once (docs/04 §6, R-10). Runs after every
/// write and on start/resume.
final class NotificationSync {
  NotificationSync({
    required Clock clock,
    required NotificationPlanner planner,
    required NotificationGateway gateway,
    required OccurrenceRepository occurrences,
    required SeriesRepository series,
    required SettingsRepository settings,
    Future<DateTime?> Function()? testAlarmAt,
    SubtaskRepository? subtasks,
    WakeUpArming? arming,
    TaskAlarmArming? taskAlarms,
    WakeUpDayRepository? days,
    DeviceReporter? devices,
    this.ringsWakeUp = false,
  }) : _devices = devices,
       _clock = clock,
       _planner = planner,
       _gateway = gateway,
       _occurrences = occurrences,
       _series = series,
       _settings = settings,
       _testAlarmAt = testAlarmAt,
       _subtasks = subtasks,
       _arming = arming,
       _taskAlarms = taskAlarms,
       _days = days;

  // Alert offsets are <= 1 day (maxAlertOffsetMin) and blocks <= 1 day long,
  // so every fire time in the horizon belongs to a block in this margin.
  static const _margin = Duration(days: 2);

  final Clock _clock;
  final NotificationPlanner _planner;
  final NotificationGateway _gateway;
  final OccurrenceRepository _occurrences;
  final SeriesRepository _series;
  final SettingsRepository _settings;

  /// The requested test alarm (M6.5.9), planned like any reminder.
  final Future<DateTime?> Function()? _testAlarmAt;

  /// Which tasks have a step left, for Smallest step (M10.6).
  final SubtaskRepository? _subtasks;

  /// Arms the Wake Up alarms through `AlarmGateway` (docs/15 W1b); null
  /// rings them all on the notification path.
  final WakeUpArming? _arming;

  /// Arms the alerts set to Alarm through `AlarmGateway` (ED-526); null
  /// rings them all as notifications.
  final TaskAlarmArming? _taskAlarms;

  /// This device's mornings: a card "Start the day" calls the check off.
  final WakeUpDayRepository? _days;

  /// Whether this device can ring the Wake Up alarm: phones and tablets
  /// (docs/15 W1). Which one does is [_devices]' call (ED-084).
  final bool ringsWakeUp;

  /// This install on the account's device list: whether it is the one
  /// that rings ("Alarm sounds on"), and its row. Null rings on every
  /// phone, as before the list.
  final DeviceReporter? _devices;

  /// Re-plans [userId]'s notifications and applies the delta to the OS;
  /// nothing unless [userId] is the owner shown (CR-160 I6, I8): a run
  /// queued before a change of owner must not plan, arm or cancel anything
  /// for the owner who left. The switch's own run plans the new one.
  Future<void> resync(String userId) async {
    final shown = await _settings.findLocalProfile();
    if (shown?.id != userId) return;
    final profile = await _settings.watchProfile(userId).first;
    if (profile == null) return;
    final now = _clock.nowUtc();
    final blocks = await _occurrences
        .watchRange(
          userId,
          now.subtract(_margin),
          now.add(_planner.horizon + _margin),
        )
        .first;
    final series = await _series.watchActive(userId).first;
    final here = ringsWakeUp && (await _devices?.ringsHere(profile) ?? true);
    final wakeUps = _planner.wakeUps(
      occurrences: blocks,
      tzId: profile.tzId,
      daily: profile.settings,
      ringsWakeUp: here,
    );
    final armed = await _armWakeUps(profile, blocks, wakeUps, here: here);
    await _devices?.report(
      profile,
      ringsHere: here,
      nextWakeUtc: wakeUps
          .map((w) => w.fireAtUtc)
          .fold<DateTime?>(null, (a, b) => a == null || b.isBefore(a) ? b : a),
    );
    final desired = _planner.plan(
      occurrences: blocks,
      tzId: profile.tzId,
      seriesAlerts: <String, List<Alert>>{
        for (final s in series) s.id: s.alerts,
      },
      quietHours: profile.settings.quietHours,
      daily: profile.settings,
      defaultSound: profile.settings.reminderSound,
      seriesSounds: <String, String?>{for (final s in series) s.id: s.soundId},
      startSound: profile.settings.startSoundId,
      testAlarmAtUtc: await _testAlarmAt?.call(),
      withSteps: await _withSteps(userId, blocks),
      ringsWakeUp: here,
      armedWakeUps: armed,
      // Task alarms ring on the same one device as Wake Up (ED-526).
      ringsTaskAlarms: here,
    );
    final armedAlarms = await _armTaskAlarms(profile, blocks, desired, here);
    final diff = NotificationPlanner.diff([
      for (final n in desired)
        if (!armedAlarms.contains(n.id)) n,
    ], await _gateway.pending());
    if (diff.cancel.isEmpty && diff.schedule.isEmpty) return;
    await _gateway.apply(diff);
  }

  /// The Wake Up instants `AlarmGateway` rings (docs/15 W1b), each with
  /// its Wake Up Check: the first dot's Smallest step, and called off for
  /// a day that already began (15 W3).
  Future<Set<DateTime>> _armWakeUps(
    Profile profile,
    List<Occurrence> blocks,
    List<PlannedNotification> wakeUps, {
    required bool here,
  }) async {
    final arming = _arming;
    if (arming == null || !ringsWakeUp) return const {};
    // Another device is the one that rings: take back what this one armed.
    if (!here) return arming.disarm();
    return arming.arm(
      wakeUps,
      profile: profile,
      tasks: {for (final o in blocks) o.id: o},
      steps: await _firstSteps(profile.id, {
        for (final w in wakeUps) w.occurrenceId,
      }),
      startedDays: await _startedDays(profile, blocks),
    );
  }

  /// The ids of [desired]'s alarms `AlarmGateway` rings (ED-526), which
  /// the notification path leaves out; on a device that doesn't ring, it
  /// takes back what it armed.
  Future<Set<int>> _armTaskAlarms(
    Profile profile,
    List<Occurrence> blocks,
    List<PlannedNotification> desired,
    bool here,
  ) async {
    final arming = _taskAlarms;
    if (arming == null || !ringsWakeUp) return const {};
    return arming.arm(
      here ? desired : const [],
      profile: profile,
      tasks: {for (final o in blocks) o.id: o},
    );
  }

  /// The Smallest step of each of [ids] whose steps aren't started.
  Future<Map<String, Subtask>> _firstSteps(
    String userId,
    Set<String> ids,
  ) async {
    final subtasks = _subtasks;
    if (subtasks == null || ids.isEmpty) return const {};
    final byTask = <String, List<Subtask>>{};
    for (final s in await subtasks.watchForOccurrences(userId, ids).first) {
      (byTask[s.occurrenceId] ??= []).add(s);
    }
    return {
      for (final MapEntry(:key, :value) in byTask.entries)
        if (stepsNotStarted(value)) key: ?smallestStep(value),
    };
  }

  /// Days something really started (B1) or the Wake Up card's Start the
  /// day was tapped: their Wake Up Check is called off (15 W3).
  Future<Set<String>> _startedDays(
    Profile profile,
    List<Occurrence> blocks,
  ) async {
    final today = wakeUpDateKey(_clock.nowUtc(), profile.tzId);
    final row = await _days?.watch(today).first;
    return {
      for (final o in blocks)
        if (o.actualStartUtc case final at?) wakeUpDateKey(at, profile.tzId),
      if (row?.startedAtUtc != null) today,
    };
  }

  /// Occurrences among [blocks] with steps to do and none ticked yet.
  Future<Set<String>> _withSteps(String userId, List<Occurrence> blocks) async {
    final subtasks = _subtasks;
    final ids = {
      for (final o in blocks)
        if (o.actualStartUtc == null) o.id,
    };
    if (subtasks == null || ids.isEmpty) return const {};
    final steps = await subtasks.watchForOccurrences(userId, ids).first;
    final byTask = <String, List<Subtask>>{};
    for (final s in steps) {
      (byTask[s.occurrenceId] ??= []).add(s);
    }
    return {
      for (final MapEntry(:key, :value) in byTask.entries)
        if (stepsNotStarted(value)) key,
    };
  }
}
