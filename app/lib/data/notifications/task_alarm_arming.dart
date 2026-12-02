import 'package:dottoday/data/db/app_database.dart';
import 'package:dottoday/data/notifications/notification_content.dart';
import 'package:dottoday/domain/entities/occurrence.dart';
import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/domain/notifications/alarm_capabilities.dart';
import 'package:dottoday/domain/notifications/planned_notification.dart';
import 'package:dottoday/domain/notifications/task_alarm.dart';
import 'package:timezone/timezone.dart' as tz;

/// Hands the task alerts set to Alarm to [AlarmGateway] (ED-526, M21.4
/// part 3) and returns the notification ids it armed, which the
/// notification path then leaves out, so each alert rings once (R-10).
///
/// As [WakeUpArming], the armed ids are kept per device in `local_meta`:
/// an engine that can't reach the gateway still leaves out what the last
/// reachable sync armed, and rings the rest as notifications.
final class TaskAlarmArming {
  const TaskAlarmArming(this._gateway, this._db, {bool Function()? minimal})
    : _minimal = minimal;

  static const _key = 'armed_task_alarms';

  final AlarmGateway _gateway;
  final AppDatabase _db;

  /// Whether Android's ringing screen is Minimal mode's (the provider asks
  /// `LayoutPolicy`, as for Wake Up).
  final bool Function()? _minimal;

  /// Arms the [planned] notifications whose `alarm` is set, for
  /// [profile]; [tasks] finds each one's task by id. Planned alarms of a
  /// task no longer there are left to the notification path, which drops
  /// them too.
  Future<Set<int>> arm(
    List<PlannedNotification> planned, {
    required Profile profile,
    required Map<String, Occurrence> tasks,
  }) async {
    final minimal = _minimal?.call() ?? false;
    final alarms = [
      for (final p in planned)
        if (p.alarm && tasks[p.occurrenceId] != null)
          composeTaskAlarm(
            p,
            task: tasks[p.occurrenceId]!,
            profile: profile,
            minimal: minimal,
          ),
    ];
    final known = await _read();
    // Nothing to arm and nothing armed: no call, as on the Mac and web.
    if (alarms.isEmpty && known == null) return const {};
    final armed = await _gateway.syncTaskAlarms(
      alarms,
      live: TaskAlarm.liveTasks(tasks.values),
    );
    if (armed == null) return known ?? const {};
    await _write(armed.isEmpty ? null : armed);
    return armed;
  }

  /// Disarms every task alarm and forgets them: a change of owner (CR-160
  /// I8), as `WakeUpArming.disarmAll`.
  Future<void> disarmAll() async {
    if (!await _gateway.disarmTaskAlarms()) return;
    await _write(null);
  }

  Future<Set<int>?> _read() async {
    final row = await (_db.select(
      _db.localMeta,
    )..where((m) => m.key.equals(_key))).getSingleOrNull();
    if (row == null) return null;
    return {...row.value.split(',').map(int.tryParse).nonNulls};
  }

  Future<void> _write(Set<int>? armed) async {
    if (armed == null) {
      await (_db.delete(_db.localMeta)..where((m) => m.key.equals(_key))).go();
      return;
    }
    await _db
        .into(_db.localMeta)
        .insertOnConflictUpdate(
          LocalMetaCompanion.insert(key: _key, value: armed.join(',')),
        );
  }
}

/// [planned] (an alert set to Alarm) as the alarm the OS rings: the
/// task's title, its buttons in [profile]'s language, and the Task alarms
/// page's sound and snooze length (ED-530). Android's ringing screen also
/// shows "until 10:30 AM · 1 h 30" ([minimal]: Minimal mode's screen).
TaskAlarm composeTaskAlarm(
  PlannedNotification planned, {
  required Occurrence task,
  required Profile profile,
  bool minimal = false,
}) {
  final l10n = notificationL10n(profile.locale);
  final end = task.endUtc;
  return _compose(
    profile,
    notificationId: planned.id,
    occurrenceId: task.id,
    fireAtUtc: planned.fireAtUtc,
    taskStartUtc: task.startUtc,
    title: task.title,
    // In the task's own zone, as its card shows it.
    line: end == null
        ? ''
        : l10n.taskAlarmUntil(
            notificationTime(end, profile, tzId: task.tzId),
            notificationLength(l10n, task.durationMin),
          ),
    minimal: minimal,
  );
}

/// Task alarms' test (ED-530): a real task alarm at [fireAtUtc] titled
/// "Test alarm"; its buttons only end it.
TaskAlarm composeTestTaskAlarm(
  Profile profile,
  DateTime fireAtUtc, {
  bool minimal = false,
}) => _compose(
  profile,
  notificationId: TaskAlarm.testNotificationId,
  occurrenceId: TaskAlarm.testOccurrenceId,
  fireAtUtc: fireAtUtc,
  title: notificationL10n(profile.locale).taskAlarmTestTitle,
  line: '',
  minimal: minimal,
);

TaskAlarm _compose(
  Profile profile, {
  required int notificationId,
  required String occurrenceId,
  required DateTime fireAtUtc,
  required String title,
  required String line,
  required bool minimal,
  DateTime? taskStartUtc,
}) {
  final l10n = notificationL10n(profile.locale);
  final day = tz.TZDateTime.from(fireAtUtc, tz.getLocation(profile.tzId));
  final snooze = profile.settings.taskAlarmSnoozeMin;
  return TaskAlarm(
    notificationId: notificationId,
    occurrenceId: occurrenceId,
    fireAtUtc: fireAtUtc,
    sound: taskAlarmSound(profile.settings, day),
    title: title,
    stopLabel: l10n.taskAlarmStop,
    snoozeLabel: l10n.wakeUpSnooze,
    snoozeMinutes: snooze,
    line: line,
    startLabel: l10n.taskAlarmStartNow,
    snoozeForLabel: l10n.taskAlarmSnoozeFor(snooze),
    notTodayLabel: l10n.taskAlarmNotToday,
    minimal: minimal,
    taskStartUtc: taskStartUtc,
  );
}
