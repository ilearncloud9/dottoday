import 'package:dottoday/domain/entities/alert.dart';
import 'package:dottoday/domain/entities/enums.dart';
import 'package:dottoday/domain/entities/occurrence.dart';
import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/domain/notifications/alarm_policy.dart';
import 'package:dottoday/domain/notifications/notification_planner.dart';
import 'package:dottoday/domain/notifications/planned_notification.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tz_data;

import '../../support/fake_clock.dart';
import '../fixtures.dart';

// ED-526: an alert the user set to Alarm rings as an alarm on the one
// device that rings, never silenced by quiet hours; everywhere else, or
// with task alarms off, it is an ordinary notification.

final _now = DateTime.utc(2026, 10, 21, 8);

const _quiet = TimeWindow(start: '22:00', end: '07:00');

// 23:00Z: inside quiet hours, and not the day's first dot.
Occurrence _late(List<Alert> alerts) => occurrenceFixture().copyWith(
  id: 'late',
  startUtc: DateTime.utc(2026, 10, 21, 23),
  durationMin: 30,
  alerts: alerts,
  tzId: 'UTC',
);

Occurrence _early() => occurrenceFixture().copyWith(
  id: 'early',
  startUtc: DateTime.utc(2026, 10, 21, 9),
  durationMin: 30,
  alerts: const [Alert(kind: AlertKind.atStart)],
  tzId: 'UTC',
);

List<PlannedNotification> _plan(
  List<Alert> alerts, {
  required bool ringsHere,
  bool taskAlarms = true,
}) => NotificationPlanner(clock: FakeClock(_now))
    .plan(
      occurrences: [_early(), _late(alerts)],
      tzId: 'UTC',
      quietHours: _quiet,
      daily: Settings(taskAlarms: taskAlarms),
      ringsTaskAlarms: ringsHere,
    )
    .where((n) => n.occurrenceId == 'late')
    .toList();

void main() {
  setUpAll(tz_data.initializeTimeZones);

  group('ringsAsAlarm', () {
    const alarm = Alert(kind: AlertKind.atStart, alarm: true);
    const plain = Alert(kind: AlertKind.atStart);

    test('only an alert set to Alarm, on, on the device that rings', () {
      expect(ringsAsAlarm(alarm, taskAlarmsOn: true, ringsHere: true), isTrue);
      expect(ringsAsAlarm(plain, taskAlarmsOn: true, ringsHere: true), isFalse);
      expect(
        ringsAsAlarm(alarm, taskAlarmsOn: false, ringsHere: true),
        isFalse,
      );
      expect(
        ringsAsAlarm(alarm, taskAlarmsOn: true, ringsHere: false),
        isFalse,
      );
    });

    test('a missing alarm key reads as a notification', () {
      final a = Alert.fromJson(const {'kind': 'at_start', 'offsetMin': 0});
      expect(a.alarm, isFalse);
      expect(Alert.fromJson(alarm.toJson()).alarm, isTrue);
    });
  });

  group('the planner', () {
    test('an Alarm alert on the device that rings: alarm, loud, '
        'not silenced by quiet hours', () {
      final [n] = _plan(const [
        Alert(kind: AlertKind.atStart, alarm: true),
      ], ringsHere: true);
      expect(n.alarm, isTrue);
      expect(n.loud, isTrue);
      expect(n.silent, isFalse);
      expect(n.timeSensitive, isTrue);
    });

    test('a "before" alert can be an alarm too', () {
      final [n] = _plan(const [
        Alert(kind: AlertKind.before, offsetMin: 10, alarm: true),
      ], ringsHere: true);
      expect(n.alarm, isTrue);
      expect(n.silent, isFalse);
      expect(n.timeSensitive, isTrue);
    });

    test('on another device: a normal notification, quiet hours apply', () {
      final [n] = _plan(const [
        Alert(kind: AlertKind.atStart, alarm: true),
      ], ringsHere: false);
      expect(n.alarm, isFalse);
      expect(n.loud, isFalse);
      expect(n.silent, isTrue);
    });

    test('with task alarms off: a normal notification, choice kept', () {
      const alerts = [Alert(kind: AlertKind.atStart, alarm: true)];
      final [n] = _plan(alerts, ringsHere: true, taskAlarms: false);
      expect(n.alarm, isFalse);
      expect(n.silent, isTrue);
      expect(alerts.single.alarm, isTrue);
    });

    test('a snoozed task with an Alarm alert rings its snooze as one '
        "(the card's Snooze 5 min)", () {
      final snoozed = _late(const [
        Alert(kind: AlertKind.atStart, alarm: true),
      ]).copyWith(snoozedUntilUtc: DateTime.utc(2026, 10, 21, 23, 5));
      final plan = NotificationPlanner(clock: FakeClock(_now)).plan(
        occurrences: [_early(), snoozed],
        tzId: 'UTC',
        quietHours: _quiet,
        daily: const Settings(),
        ringsTaskAlarms: true,
      );
      final n = plan.singleWhere(
        (n) => n.alertIndex == PlannedNotification.snoozeIndex,
      );
      expect(n.alarm, isTrue);
      expect(n.silent, isFalse);
    });

    test('an alert left as a notification is unchanged', () {
      final [n] = _plan(const [
        Alert(kind: AlertKind.atStart),
      ], ringsHere: true);
      expect(n.alarm, isFalse);
      expect(n.loud, isFalse);
      expect(n.silent, isTrue);
    });
  });
}
