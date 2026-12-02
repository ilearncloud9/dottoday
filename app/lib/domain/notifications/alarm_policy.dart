import 'package:dottoday/domain/entities/alert.dart';
import 'package:dottoday/domain/entities/enums.dart';
import 'package:dottoday/domain/entities/occurrence.dart';
import 'package:dottoday/domain/time/wall_clock.dart';
import 'package:timezone/timezone.dart' as tz;

/// Which dot-starts ring alarm-loud (11-standout-roadmap A0, docs/09
/// M6.5.3): the first dot of each local day and every routine-start dot.
/// Everything else is a normal time-sensitive ping. No per-task tiers in
/// v1 (deferred).
///
/// "First dot of the day" is the earliest scheduled task that starts on
/// that day in [location], whatever its state: once it is done or skipped
/// the user is already up, so no later dot that day becomes the alarm
/// (rejected: promoting the next planned dot, which would wake a user who
/// ticked the first one early). Trashed and Inbox rows don't count.
///
/// ```dart
/// loudStartIds(rows, berlin); // {'first-on-mon', 'first-on-tue', …}
/// ```
Set<String> loudStartIds(
  Iterable<Occurrence> occurrences,
  tz.Location location, {
  Set<String> routineStartIds = const {},
}) => {...firstDotIds(occurrences, location), ...routineStartIds};

/// The first dot of each local day in [location] that is still planned
/// (see [loudStartIds] for why a done or skipped first dot hands nothing
/// on). The Wake Up alarm reads it too (docs/15 W1): a first dot within
/// [wakeUpQuietWindow] of a ringing Wake Up is a normal notification.
Set<String> firstDotIds(
  Iterable<Occurrence> occurrences,
  tz.Location location,
) {
  final firstByDay = <DateTime, Occurrence>{};
  for (final o in occurrences) {
    final start = o.startUtc;
    if (start == null || o.deletedAt != null) continue;
    final wall = utcToWallClock(location, start);
    final day = DateTime(wall.year, wall.month, wall.day);
    final best = firstByDay[day];
    if (best == null || _earlier(o, best)) firstByDay[day] = o;
  }
  return {
    for (final o in firstByDay.values)
      if (o.status == OccurrenceStatus.planned) o.id,
  };
}

/// How close to a ringing Wake Up alarm the day's first dot stops ringing
/// loud itself, either side (owner, 2026-10-31): one alarm a morning.
const wakeUpQuietWindow = Duration(minutes: 30);

/// Earlier start wins; a tie goes to the lower id so the choice is stable.
bool _earlier(Occurrence a, Occurrence b) {
  final byStart = a.startUtc!.compareTo(b.startUtc!);
  return byStart != 0 ? byStart < 0 : a.id.compareTo(b.id) < 0;
}

/// Whether [alert] rings as an alarm on this install (ED-526): the user set
/// it to Alarm, task alarms are on ([taskAlarmsOn], Settings › Reminders),
/// and this is the device that rings ([ringsHere]: "Alarm sounds on",
/// ED-084). Anywhere else it is an ordinary notification, so two devices
/// never ring for one task.
///
/// ```dart
/// ringsAsAlarm(const Alert(kind: AlertKind.atStart, alarm: true),
///     taskAlarmsOn: true, ringsHere: false); // false: another device rings
/// ```
bool ringsAsAlarm(
  Alert alert, {
  required bool taskAlarmsOn,
  required bool ringsHere,
}) => alert.alarm && taskAlarmsOn && ringsHere;

/// How many alerts set to Alarm the planned tasks of [occurrences] have
/// that start after [nowUtc]: the Task alarms row's "2 alerts ring"
/// (ED-530). Done, skipped, deleted and Inbox tasks count none. A repeat
/// without alerts of its own counts its series' ([seriesAlerts] by series
/// id), as the notification planner rings them (M21.4 part 5).
///
/// ```dart
/// countAlarmAlerts([task], now); // 1 when task has one Alarm alert
/// ```
int countAlarmAlerts(
  Iterable<Occurrence> occurrences,
  DateTime nowUtc, {
  Map<String, List<Alert>> seriesAlerts = const {},
}) {
  var count = 0;
  for (final o in occurrences) {
    final start = o.startUtc;
    if (start == null || !start.isAfter(nowUtc)) continue;
    if (o.deletedAt != null || o.status != OccurrenceStatus.planned) continue;
    final alerts = o.alerts ?? seriesAlerts[o.seriesId] ?? const [];
    count += alerts.where((a) => a.alarm).length;
  }
  return count;
}
