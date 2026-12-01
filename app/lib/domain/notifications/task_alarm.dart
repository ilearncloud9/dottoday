import 'package:dottoday/domain/notifications/sound_catalogue.dart';

/// One task alert set to Alarm, as the OS alarm path arms it (ED-526,
/// M21.4 part 3): AlarmKit on iOS 26+. Built from a planned notification
/// whose `alarm` is true; where nothing arms it, that notification rings
/// instead, loud and time-sensitive.
final class TaskAlarm {
  const TaskAlarm({
    required this.notificationId,
    required this.occurrenceId,
    required this.fireAtUtc,
    required this.sound,
    required this.title,
    required this.stopLabel,
    required this.snoozeLabel,
    this.snoozeMinutes = defaultSnoozeMinutes,
  });

  /// The board's "Snooze 5 min" (ED-526 step 3).
  static const defaultSnoozeMinutes = 5;

  /// The planned notification's OS id: what the notification path leaves
  /// out once this is armed, so the alert rings exactly once (R-10).
  final int notificationId;

  /// The task Stop opens a card for.
  final String occurrenceId;

  final DateTime fireAtUtc;

  /// The alarm sound: Wake Up's (`wakeUpSound`, varied with it) until
  /// task alarms get their own on the Task alarms page.
  final CatalogueSound sound;

  /// The task's title: shown by the OS on the alarm, never logged.
  final String title;
  final String stopLabel;
  final String snoozeLabel;
  final int snoozeMinutes;

  /// The alarm's own id on the OS side, never a Wake Up's (`wakeup:…`).
  String get id => 'task:$notificationId';
}
