import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/data/notifications/fln_exact_alarms.dart';
import 'package:dottoday/data/notifications/os_alarm_gateway.dart';
import 'package:dottoday/data/notifications/permission_providers.dart';
import 'package:dottoday/domain/notifications/alarm_capabilities.dart';
import 'package:dottoday/domain/notifications/exact_alarms.dart';
import 'package:dottoday/domain/notifications/notification_health.dart';
import 'package:dottoday/domain/notifications/sound_catalogue.dart';
import 'package:dottoday/domain/notifications/task_alarm.dart';
import 'package:dottoday/domain/notifications/wake_up_alarm.dart';
import 'package:dottoday/domain/notifications/wake_up_arc.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

// The Wake Up alarm's channel (docs/15 W1b, ADR-0017): what the app hands
// AlarmKit and Android's ringing service, and how a missing handler reads.

const _channel = MethodChannel('dottoday/alarm-test');

final _alarm = WakeUpAlarm(
  id: 'wakeup:2026-11-02',
  fireAtUtc: DateTime.utc(2026, 11, 2, 6, 30),
  sound: catalogueSound('start.bells')!,
  title: 'Wake Up',
  body: 'First: Run at 07:00',
  stopLabel: "I'm up",
  snoozeLabel: 'Snooze',
  snoozeMinutes: 9,
  snoozeLimit: 3,
  rampSeconds: 30,
);

OsAlarmGateway _gateway(HealthPlatform platform) => OsAlarmGateway(
  platform: platform,
  permission: const UnwiredNotificationPermission(),
  exactAlarms: const AlwaysExactAlarms(),
  channel: _channel,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final calls = <MethodCall>[];

  void answer(Object? Function(MethodCall call) reply) =>
      messenger.setMockMethodCallHandler(_channel, (call) async {
        calls.add(call);
        return reply(call);
      });

  setUp(calls.clear);
  tearDown(() => messenger.setMockMethodCallHandler(_channel, null));

  test(
    'sync: each alarm with its platform sound file; armed instants back',
    () async {
      answer((call) => [_alarm.fireAtUtc.millisecondsSinceEpoch]);
      final armed = await _gateway(HealthPlatform.iphone).sync([_alarm]);
      expect(armed, {_alarm.fireAtUtc});
      final args = calls.single.arguments as Map;
      expect(args['started'], isEmpty);
      final sent = (args['alarms'] as List).single as Map;
      expect(sent['id'], 'wakeup:2026-11-02');
      expect(sent['sound'], 'start_bells.caf');
      expect(sent['snoozeMin'], 9);
      expect(sent['snoozeLimit'], 3);
      expect(sent['stop'], "I'm up");
      expect(sent['arcs'], isEmpty);

      calls.clear();
      await _gateway(HealthPlatform.android).sync([_alarm]);
      expect(
        (((calls.single.arguments as Map)['alarms'] as List).single
            as Map)['sound'],
        'start_bells',
      );
    },
  );

  test(
    'the day\'s dots go with their colour in each theme (E-R2-19-B)',
    () async {
      answer((call) => const <int>[]);
      final dots = _alarm.withArcs(const [
        WakeUpArc(from: 0.01, to: 0.04, colorKey: 'indigo'),
      ]);
      await _gateway(HealthPlatform.android).sync([dots]);
      final sent =
          ((calls.single.arguments as Map)['alarms'] as List).single as Map;
      final arc = (sent['arcs'] as List).single as Map;
      expect(arc['from'], 0.01);
      expect(arc['to'], 0.04);
      expect(arc['light'], TaskColor.indigo.color.toARGB32());
      expect(arc['dark'], TaskColor.indigo.dark.toARGB32());
    },
  );

  test('no handler: sync is "out of reach", test arms nothing', () async {
    final gateway = _gateway(HealthPlatform.android);
    expect(await gateway.sync([_alarm]), isNull);
    expect(await gateway.test(_alarm), isFalse);
    expect(await gateway.disarmAll(), isFalse);
  });

  test('the Mac and the web never call the channel', () async {
    answer((call) => fail('called ${call.method}'));
    final gateway = _gateway(HealthPlatform.mac);
    expect(await gateway.sync([_alarm]), isEmpty);
    expect(await gateway.test(_alarm), isFalse);
    expect(await gateway.disarmAll(), isTrue);
    expect(calls, isEmpty);
  });

  test('iPhone: AlarmKit status by name', () async {
    for (final (name, tier) in [
      ('authorized', AlarmTier.alarm),
      ('notAsked', AlarmTier.timeSensitive),
      ('needsUpdate', AlarmTier.timeSensitive),
    ]) {
      answer((call) => name);
      expect((await _gateway(HealthPlatform.iphone).capabilities()).tier, tier);
    }
  });

  test('requestAuthorization asks only where never asked', () async {
    var status = 'denied';
    answer((call) => call.method == 'alarmKitStatus' ? status : null);
    await _gateway(HealthPlatform.iphone).requestAuthorization();
    expect(calls.map((c) => c.method), ['alarmKitStatus']);
    status = 'notAsked';
    calls.clear();
    await _gateway(HealthPlatform.iphone).requestAuthorization();
    expect(calls.map((c) => c.method), ['alarmKitStatus', 'allowAlarms']);
  });

  test(
    'Android: the switch asks for Alarms & reminders while it is off',
    () async {
      final exact = _Exact(on: false);
      final android = OsAlarmGateway(
        platform: HealthPlatform.android,
        permission: const UnwiredNotificationPermission(),
        exactAlarms: exact,
        channel: _channel,
      );
      // On launch nothing opens by itself.
      await android.requestAuthorization(promptOnly: true);
      expect(exact.requests, 0);
      await android.requestAuthorization();
      expect(exact.requests, 1);
      exact.on = true;
      await android.requestAuthorization();
      expect(exact.requests, 1, reason: 'already allowed');
      expect(calls, isEmpty, reason: 'AlarmKit is iPhone only');
    },
  );

  test('iPhone: the launch prompt shows where never asked', () async {
    answer((call) => call.method == 'alarmKitStatus' ? 'notAsked' : null);
    await _gateway(
      HealthPlatform.iphone,
    ).requestAuthorization(promptOnly: true);
    expect(calls.map((c) => c.method), ['alarmKitStatus', 'allowAlarms']);
  });

  test(
    'sync: the Wake Up Check rides with its alarm; started days go too',
    () async {
      answer((call) => <int>[]);
      await _gateway(HealthPlatform.android).sync(
        [
          WakeUpAlarm(
            id: _alarm.id,
            fireAtUtc: _alarm.fireAtUtc,
            sound: _alarm.sound,
            title: _alarm.title,
            body: _alarm.body,
            stopLabel: _alarm.stopLabel,
            snoozeLabel: _alarm.snoozeLabel,
            check: const WakeUpCheck(
              minutes: 10,
              occurrenceId: 'run',
              title: 'Start Run?',
              body: 'Tap to start.',
              startLabel: 'Start',
              loud: true,
            ),
          ),
        ],
        startedDays: {'2026-11-01'},
      );
      final args = calls.single.arguments as Map;
      expect(args['started'], ['2026-11-01']);
      final sent = (args['alarms'] as List).single as Map;
      expect(sent['checkMin'], 10);
      expect(sent['checkTarget'], 'run');
      expect(sent['checkLoud'], isTrue);
      expect(sent['checkStart'], 'Start');
    },
  );

  // Task alarms (ED-526, M21.4 parts 3 and 4): both phones arm them, each
  // with its own sound file; Android also gets the ringing screen's words.
  final task = TaskAlarm(
    notificationId: 41,
    occurrenceId: 'gym',
    fireAtUtc: DateTime.utc(2026, 12, 2, 9),
    sound: catalogueSound('start.bells')!,
    title: 'Gym',
    stopLabel: 'Stop',
    snoozeLabel: 'Snooze',
    snoozeMinutes: 10,
    line: 'until 10:00 AM · 1 h',
    startLabel: 'Start now',
    snoozeForLabel: 'Snooze 10 min',
    notTodayLabel: 'Not today',
    minimal: true,
    taskStartUtc: DateTime.utc(2026, 12, 2, 9),
  );

  test('task alarms: both phones arm them; the Mac never calls', () async {
    answer((call) => [41]);
    expect(
      await _gateway(
        HealthPlatform.iphone,
      ).syncTaskAlarms([task], live: {'gym@1'}),
      {41},
    );
    expect(
      (((calls.single.arguments as Map)['alarms'] as List).single
          as Map)['sound'],
      'start_bells.caf',
    );
    calls.clear();
    expect(
      await _gateway(
        HealthPlatform.android,
      ).syncTaskAlarms([task], live: {'gym@1'}),
      {41},
    );
    final sent =
        ((calls.single.arguments as Map)['alarms'] as List).single as Map;
    expect(sent['id'], 'task:41');
    expect(sent['sound'], 'start_bells');
    expect(sent['line'], 'until 10:00 AM · 1 h');
    expect(sent['start'], 'Start now');
    expect(sent['snoozeFor'], 'Snooze 10 min');
    expect(sent['notToday'], 'Not today');
    expect(sent['snoozeMin'], 10);
    expect(sent['minimal'], isTrue);
    expect(
      sent['taskStartMs'],
      DateTime.utc(2026, 12, 2, 9).millisecondsSinceEpoch,
    );
    // What a snoozed or ringing alarm needs to go on (M21.4 part 5).
    expect((calls.single.arguments as Map)['live'], ['gym@1']);
    calls.clear();
    expect(
      await _gateway(HealthPlatform.mac).syncTaskAlarms([task], live: const {}),
      isEmpty,
    );
    expect(calls, isEmpty);
  });

  test('task alarm choices: read by kind, unknown ones dropped', () async {
    answer(
      (call) => [
        {'occurrenceId': 'gym', 'kind': 'notToday'},
        {'occurrenceId': 'run', 'kind': 'start'},
        {'occurrenceId': 'tea', 'kind': 'stopped'},
        {'occurrenceId': 'odd', 'kind': 'later'},
      ],
    );
    final events = await _gateway(
      HealthPlatform.android,
    ).drainTaskAlarmEvents();
    expect(calls.single.method, 'drainTaskEvents');
    expect(events, [
      (occurrenceId: 'gym', kind: TaskAlarmEventKind.notToday),
      (occurrenceId: 'run', kind: TaskAlarmEventKind.start),
      (occurrenceId: 'tea', kind: TaskAlarmEventKind.stopped),
    ]);
  });
}

/// "Alarms & reminders", allowed or not; counts the settings visits.
final class _Exact implements ExactAlarms {
  _Exact({required this.on});

  bool on;
  var requests = 0;

  @override
  Future<bool> allowed() async => on;

  @override
  Future<void> request() async => requests++;
}
