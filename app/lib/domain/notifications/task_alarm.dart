import 'package:dottoday/domain/entities/enums.dart';
import 'package:dottoday/domain/entities/occurrence.dart';
import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/domain/notifications/sound_catalogue.dart';
import 'package:dottoday/domain/notifications/sound_resolution.dart';
import 'package:dottoday/domain/notifications/wake_up_alarm.dart';

/// Snooze lengths the Task alarms page offers, in minutes (ED-530).
const taskAlarmSnoozeChoices = [5, 10, 15];

/// What a task alarm plays on the civil [date] (ED-530): with
/// `taskAlarmVarySound`, one cue of its own rotation per day; else
/// `taskAlarmSoundId`; unset, the Wake Up sound of that day.
///
/// ```dart
/// taskAlarmSound(const Settings(taskAlarmSoundId: 'start.bells'), day);
/// // start.bells
/// ```
CatalogueSound taskAlarmSound(Settings settings, DateTime date) {
  if (settings.taskAlarmVarySound) {
    return soundOfDay(soundRotation(settings.taskAlarmRotationIds), date);
  }
  final id = settings.taskAlarmSoundId;
  if (id == null) return wakeUpSound(settings, date);
  return resolveStartSound(id);
}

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
    required this.snoozeMinutes,
    this.line = '',
    this.startLabel = '',
    this.snoozeForLabel = '',
    this.notTodayLabel = '',
    this.minimal = false,
    this.taskStartUtc,
  });

  /// How [liveTasks] names a task still planned at [startUtc]: a snoozed
  /// alarm stays only while its task's key is among them (M21.4 part 5).
  static String liveKey(String occurrenceId, DateTime startUtc) =>
      '$occurrenceId@${startUtc.millisecondsSinceEpoch}';

  /// The keys ([liveKey]) of [tasks] still planned and not deleted: what a
  /// snoozed or ringing alarm needs to go on (M21.4 part 5). A task done,
  /// deleted or moved since its alarm rang ends that alarm at the next sync.
  static Set<String> liveTasks(Iterable<Occurrence> tasks) => {
    for (final o in tasks)
      if (o.startUtc case final start?
          when o.deletedAt == null && o.status == OccurrenceStatus.planned)
        liveKey(o.id, start),
  };

  /// Stopping the test alarm opens its card with this id (ED-530).
  static const testOccurrenceId = 'test';

  /// The test alarm's notification id: never a planned one's.
  static const testNotificationId = 0;

  /// The planned notification's OS id: what the notification path leaves
  /// out once this is armed, so the alert rings exactly once (R-10).
  final int notificationId;

  /// The task Stop opens a card for.
  final String occurrenceId;

  final DateTime fireAtUtc;

  /// The alarm sound ([taskAlarmSound]).
  final CatalogueSound sound;

  /// The task's title: shown by the OS on the alarm, never logged.
  final String title;
  final String stopLabel;
  final String snoozeLabel;

  /// Snooze's length, `taskAlarmSnoozeMin` (ED-530).
  final int snoozeMinutes;

  /// Android's ringing screen, which Dottoday draws (ED-526 step 3):
  /// "until 10:30 AM · 1 h 30", Start now, "Snooze 5 min", Not today, and
  /// whether it is Minimal mode's screen. iOS's alarm shows none of them.
  final String line;
  final String startLabel;
  final String snoozeForLabel;
  final String notTodayLabel;
  final bool minimal;

  /// The task's start when this was armed, for [liveKey]; null for the
  /// test alarm, which a sync never ends.
  final DateTime? taskStartUtc;

  /// The alarm's own id on the OS side, never a Wake Up's (`wakeup:…`);
  /// the test's is `task:test`, which a sync leaves alone.
  String get id => occurrenceId == testOccurrenceId
      ? 'task:$testOccurrenceId'
      : 'task:$notificationId';
}

/// What was chosen on a task alarm, for the app to carry out (ED-526):
/// iPhone's Stop opens the card; Android's ringing screen has the card's
/// choices itself, so Start now opens Focus and Not today moves the task to
/// the Inbox when the app next runs.
enum TaskAlarmEventKind { stopped, start, notToday }

/// One choice on the alarm of the task [occurrenceId].
typedef TaskAlarmEvent = ({String occurrenceId, TaskAlarmEventKind kind});
