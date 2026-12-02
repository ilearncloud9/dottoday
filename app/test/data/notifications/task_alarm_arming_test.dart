import 'package:dottoday/data/db/app_database.dart';
import 'package:dottoday/data/notifications/task_alarm_arming.dart';
import 'package:dottoday/domain/entities/enums.dart';
import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/domain/notifications/planned_notification.dart';
import 'package:dottoday/domain/notifications/task_alarm.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:timezone/data/latest.dart' as tz_data;

import '../../domain/fixtures.dart';
import '../../support/timeline_fakes.dart';

// Task alarms through AlarmGateway (ED-526, M21.4 part 3): only alerts set
// to Alarm are armed, with the task's words; what was armed is remembered
// on the device, so the notification path never rings one twice (R-10).

final _at = DateTime.utc(2026, 12, 2, 9);

PlannedNotification _planned(int id, {bool alarm = true}) =>
    PlannedNotification(
      id: id,
      occurrenceId: 'gym',
      alertIndex: 0,
      fireAtUtc: _at,
      kind: AlertKind.atStart,
      loud: alarm,
      alarm: alarm,
    );

void main() {
  setUpAll(tz_data.initializeTimeZones);
  setUpAll(initializeDateFormatting);

  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  final profile = profileFixture().copyWith(
    tzId: 'UTC',
    settings: const Settings(wakeUpSoundId: 'start.bells'),
  );
  final gym = occurrenceFixture().copyWith(id: 'gym', title: 'Gym');

  test('arms only the alarms, each with its own id and words', () async {
    final gateway = FakeAlarmGateway();
    final armed = await TaskAlarmArming(gateway, db).arm(
      [_planned(41), _planned(42, alarm: false)],
      profile: profile,
      tasks: {'gym': gym},
    );
    expect(armed, {41});
    final a = gateway.taskAlarms.single;
    expect(a.id, 'task:41');
    expect(a.occurrenceId, 'gym');
    expect(a.title, 'Gym');
    expect(a.stopLabel, 'Stop');
    expect(a.snoozeLabel, 'Snooze');
    expect(a.snoozeMinutes, 5);
    expect(a.sound.id, 'start.bells');
  });

  test("the Task alarms page's sound and snooze length (ED-530)", () {
    final own = profile.copyWith(
      settings: const Settings(
        wakeUpSoundId: 'start.bells',
        taskAlarmSoundId: 'start.rain',
        taskAlarmSnoozeMin: 15,
      ),
    );
    final a = composeTaskAlarm(_planned(41), task: gym, profile: own);
    expect(a.sound.id, 'start.rain');
    expect(a.snoozeMinutes, 15);
  });

  test("Android's ringing screen words: the end, length and choices", () {
    final a = composeTaskAlarm(
      _planned(41),
      task: gym.copyWith(
        startUtc: DateTime.utc(2026, 12, 2, 9),
        durationMin: 90,
        tzId: 'UTC',
      ),
      profile: profile.copyWith(
        settings: const Settings(use24h: false, taskAlarmSnoozeMin: 10),
      ),
      minimal: true,
    );
    expect(a.line, 'until 10:30 AM · 1 h 30');
    expect(a.startLabel, 'Start now');
    expect(a.snoozeForLabel, 'Snooze 10 min');
    expect(a.notTodayLabel, 'Not today');
    expect(a.minimal, isTrue);
  });

  test('the live tasks: planned ones at their start; done, deleted and '
      'Inbox ones none (M21.4 part 5)', () async {
    final gateway = FakeAlarmGateway();
    final start = DateTime.utc(2026, 12, 2, 9);
    final at = gym.copyWith(startUtc: start);
    await TaskAlarmArming(gateway, db).arm(
      [_planned(41)],
      profile: profile,
      tasks: {
        'gym': at,
        'done': at.copyWith(id: 'done', status: OccurrenceStatus.done),
        'gone': at.copyWith(id: 'gone', deletedAt: start),
        'inbox': at.copyWith(id: 'inbox', startUtc: null),
      },
    );
    expect(gateway.liveTasks, {TaskAlarm.liveKey('gym', start)});
    expect(gateway.taskAlarms.single.taskStartUtc, start);
  });

  test("Android's \"until\" is in the task's own zone", () {
    final a = composeTaskAlarm(
      _planned(41),
      task: gym.copyWith(
        startUtc: DateTime.utc(2026, 12, 2, 9),
        durationMin: 60,
        tzId: 'Europe/Berlin',
      ),
      profile: profile.copyWith(settings: const Settings(use24h: true)),
    );
    expect(a.line, 'until 11:00 · 1 h');
  });

  test('the test alarm: its own id and title, never a planned one', () {
    final a = composeTestTaskAlarm(profile, _at);
    expect(a.id, 'task:test');
    expect(a.title, 'Test alarm');
    expect(a.fireAtUtc, _at);
    expect(a.sound.id, 'start.bells');
  });

  test('out of reach: what the last reachable sync armed stays out', () async {
    final gateway = FakeAlarmGateway();
    final arming = TaskAlarmArming(gateway, db);
    await arming.arm([_planned(41)], profile: profile, tasks: {'gym': gym});
    gateway.reachable = false;
    expect(
      await arming.arm([_planned(41)], profile: profile, tasks: {'gym': gym}),
      {41},
    );
  });

  test('no alarm path (Android, iOS 16–25): nothing armed, so the '
      'notifications ring', () async {
    final gateway = FakeAlarmGateway()..arms = false;
    final armed = await TaskAlarmArming(
      gateway,
      db,
    ).arm([_planned(41)], profile: profile, tasks: {'gym': gym});
    expect(armed, isEmpty);
  });

  test('a task gone: its alarm is not armed', () async {
    final gateway = FakeAlarmGateway();
    final armed = await TaskAlarmArming(
      gateway,
      db,
    ).arm([_planned(41)], profile: profile, tasks: const {});
    expect(armed, isEmpty);
    expect(gateway.taskAlarms, isEmpty);
  });

  test('none left: the armed ones are disarmed and forgotten', () async {
    final gateway = FakeAlarmGateway();
    final arming = TaskAlarmArming(gateway, db);
    await arming.arm([_planned(41)], profile: profile, tasks: {'gym': gym});
    expect(
      await arming.arm(const [], profile: profile, tasks: const {}),
      isEmpty,
    );
    expect(gateway.taskAlarms, isEmpty);
    gateway.reachable = false;
    expect(
      await arming.arm(const [], profile: profile, tasks: const {}),
      isEmpty,
    );
  });
}
