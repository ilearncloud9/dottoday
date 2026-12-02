import 'package:dottoday/domain/notifications/notification_health.dart';
import 'package:dottoday/domain/notifications/notification_permission.dart';
import 'package:dottoday/domain/notifications/task_alarm.dart';
import 'package:dottoday/domain/notifications/wake_up_alarm.dart';
import 'package:dottoday/domain/wake_up/wake_up_day.dart';

/// How loud the Wake Up alarm can be on this device (docs/15 §2): [alarm]
/// on Android with the full-screen intent and on iOS 26+ with AlarmKit
/// allowed (W1b), [timeSensitive] on other iPhones.
enum AlarmTier {
  /// Takes over the screen and rings on the alarm stream.
  alarm,

  /// iPhone: breaks through Focus, not the Silent switch.
  timeSensitive,

  /// Android without the full-screen intent or without "Alarms &
  /// reminders": a notification that rings, which Do Not Disturb and
  /// silent mode can quiet.
  headsUp,

  /// Rings nowhere on this device (no permission, or not a phone).
  none,
}

/// Why the Wake Up alarm is below the tier this device could reach; each
/// has a fix the UI turns into one button (15 §2).
enum AlarmBlocker {
  /// Mac and the web: the alarm rings on the user's phone.
  notAPhone,

  /// Notifications are off for Dottoday.
  permissionDenied,

  /// Android 14+: the full-screen intent was revoked (by Play or the user).
  fullScreenIntentRevoked,

  /// Android 12+: "Alarms & reminders" is off (a new install on Android
  /// 14+ starts that way). Android starts the ringing screen only from an
  /// exact alarm, so until it is allowed Wake Up rings as a notification.
  exactAlarmDenied,

  /// iOS 26+: Dottoday's alarms are not allowed yet (asked or turned off).
  alarmsDenied,

  /// iOS below 26 on an iPhone that can update to it.
  osTooOld,
}

/// AlarmKit on this iPhone (docs/15 §2, W1b); every other device reads
/// [unsupported].
enum AlarmKitStatus {
  /// iOS 26+, alarms allowed.
  authorized,

  /// iOS 26+, never asked.
  notAsked,

  /// iOS 26+, turned off in Settings.
  denied,

  /// Below iOS 26 on hardware that can run it.
  needsUpdate,

  /// No AlarmKit here, and no update brings it.
  unsupported,
}

/// The single answer every Wake Up surface reads (15 §2): no screen checks
/// an OS version or permission itself.
final class AlarmCapabilities {
  const AlarmCapabilities(
    this.tier, [
    this.blockers = const [],
    this.askable = false,
  ]);

  final AlarmTier tier;

  /// In the order the UI offers fixes: the first is the one to do now.
  final List<AlarmBlocker> blockers;

  /// iOS 26+ has never asked about Dottoday's alarms on this device: its
  /// own question can still be shown (task alarms ask per device, M21.4).
  final bool askable;

  /// What keeps an alarm from ringing as one here, or null: the first
  /// blocker but an older iPhone's update (it rings a loud alert) and a
  /// desktop's (it never rings). Task alarms' line and the device report
  /// read it (ED-533, ED-535).
  AlarmBlocker? get ringBlocker => blockers
      .where((b) => b != AlarmBlocker.osTooOld && b != AlarmBlocker.notAPhone)
      .firstOrNull;

  @override
  bool operator ==(Object other) =>
      other is AlarmCapabilities &&
      other.tier == tier &&
      other.askable == askable &&
      _sameList(other.blockers, blockers);

  @override
  int get hashCode => Object.hash(tier, askable, Object.hashAll(blockers));

  @override
  String toString() =>
      'AlarmCapabilities(${tier.name}, $blockers${askable ? ', askable' : ''})';
}

/// What the OS allows now → the Wake Up alarm's tier and blockers.
///
/// ```dart
/// alarmCapabilities(platform: HealthPlatform.android,
///     permission: PermissionState.granted, fullScreenIntent: false);
/// // AlarmCapabilities(headsUp, [fullScreenIntentRevoked])
/// ```
AlarmCapabilities alarmCapabilities({
  required HealthPlatform platform,
  required PermissionState permission,
  bool fullScreenIntent = true,
  bool exactAlarms = true,
  AlarmKitStatus alarmKit = AlarmKitStatus.unsupported,
}) {
  if (!platform.isPhone) {
    return const AlarmCapabilities(AlarmTier.none, [AlarmBlocker.notAPhone]);
  }
  if (platform == HealthPlatform.iphone) return _iphone(permission, alarmKit);
  if (permission != PermissionState.granted) {
    return const AlarmCapabilities(AlarmTier.none, [
      AlarmBlocker.permissionDenied,
    ]);
  }
  // Without exact alarms `WakeUpAlarms` arms nothing (Android starts the
  // ringing service only from an exact alarm), so that gap is fixed first.
  final blockers = [
    if (!exactAlarms) AlarmBlocker.exactAlarmDenied,
    if (!fullScreenIntent) AlarmBlocker.fullScreenIntentRevoked,
  ];
  return blockers.isEmpty
      ? const AlarmCapabilities(AlarmTier.alarm)
      : AlarmCapabilities(AlarmTier.headsUp, blockers);
}

/// The Wake Up alarm's port to the OS (docs/15 §3, ADR-0017): AlarmKit on
/// iOS 26+, the ringing screen on Android. Where it arms nothing (older
/// iPhones, exact alarms off, the Mac and the web) `NotificationPlanner`
/// rings the Wake Up on the notification path instead (W1a).
abstract interface class AlarmGateway {
  /// What this device can do now; re-read on resume.
  Future<AlarmCapabilities> capabilities();

  /// Opens the system page (or prompt) that removes [blocker].
  Future<void> fix(AlarmBlocker blocker);

  /// Asks for what lets Wake Up ring as an alarm, as the switch goes on:
  /// the OS's alarm prompt where it was never shown (iOS 26+), or the
  /// "Alarms & reminders" page while it is off (Android 12+). With
  /// [promptOnly] (on launch, for a switch turned on elsewhere) only the
  /// in-app prompt shows; no settings page opens by itself.
  Future<void> requestAuthorization({bool promptOnly = false});

  /// Makes [alarms] the armed set: arms new and changed ones and disarms
  /// the rest, except one ringing or snoozed now (only dismissing ends
  /// those) and the test alarm. A Wake Up Check pending for a day in
  /// [startedDays] (`yyyy-MM-dd`) is called off: the day began (15 W3).
  /// Returns the instants armed, or null when the OS side can't be reached
  /// (a background engine), so the caller keeps what it knew. Idempotent.
  Future<Set<DateTime>?> sync(
    List<WakeUpAlarm> alarms, {
    Set<String> startedDays = const {},
  });

  /// Stops and disarms every Wake Up alarm, ringing or snoozed included:
  /// the switch went off. False when the OS side can't be reached, so the
  /// caller keeps what it knew is still armed.
  Future<bool> disarmAll();

  /// What the alarms did since the last drain (rang, snoozed, stopped),
  /// oldest first, with the app perhaps closed (M17.3); empty where
  /// nothing is armed.
  Future<List<AlarmEvent>> drainEvents();

  /// Ends the morning of alarm [id] from its mission screen (15 §8), done
  /// or skipped: stops the re-ring and arms the Wake Up Check as "I'm up"
  /// would. The app records a skip itself (`wake_up_days`).
  Future<void> dismiss(String id);

  /// Pushes alarm [id]'s re-ring a minute out while its mission screen is
  /// in use (15 §8 iOS Stop): only a phone left alone rings again.
  Future<void> keepMission(String id);

  /// Makes [alarms] the armed task alarms (ED-526), apart from Wake Up's:
  /// arms new and changed ones and disarms the rest. One ringing or
  /// snoozed goes on only while its task is in [live]
  /// ([TaskAlarm.liveTasks]): done, deleted or moved, it ends (M21.4 part
  /// 5). Returns the notification ids armed (empty where this device has
  /// no alarm path: the notifications ring instead), or null when the OS
  /// side can't be reached, so the caller keeps what it knew.
  Future<Set<int>?> syncTaskAlarms(
    List<TaskAlarm> alarms, {
    required Set<String> live,
  });

  /// Disarms every task alarm (a change of owner); false out of reach.
  Future<bool> disarmTaskAlarms();

  /// The choices made on task alarms since the last drain, oldest first
  /// (iPhone's Stop; Android's Start now and Not today), for the app to
  /// carry out.
  Future<List<TaskAlarmEvent>> drainTaskAlarmEvents();

  /// Arms the Task alarms page's test [alarm] apart from
  /// [syncTaskAlarms]' set (ED-530); false when this device has no alarm
  /// path, so the caller falls back to the notification test alarm.
  Future<bool> testTaskAlarm(TaskAlarm alarm);

  /// Arms [alarm] (a [WakeUpAlarm.testId] one) apart from [sync]'s set;
  /// false when this device has no alarm path, so the caller falls back to
  /// the notification test alarm.
  Future<bool> test(WakeUpAlarm alarm);
}

/// AlarmKit rings without the notification permission, so an allowed
/// AlarmKit is the alarm tier on its own; otherwise allowing it is the
/// first fix offered.
AlarmCapabilities _iphone(PermissionState permission, AlarmKitStatus kit) {
  if (kit == AlarmKitStatus.authorized) {
    return const AlarmCapabilities(AlarmTier.alarm);
  }
  final blockers = [
    if (kit == AlarmKitStatus.notAsked || kit == AlarmKitStatus.denied)
      AlarmBlocker.alarmsDenied,
    if (permission != PermissionState.granted) AlarmBlocker.permissionDenied,
    if (kit == AlarmKitStatus.needsUpdate) AlarmBlocker.osTooOld,
  ];
  final tier = permission == PermissionState.granted
      ? AlarmTier.timeSensitive
      : AlarmTier.none;
  return AlarmCapabilities(tier, blockers, kit == AlarmKitStatus.notAsked);
}

bool _sameList(List<AlarmBlocker> a, List<AlarmBlocker> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
