// Task alarms on the Android emulator (ED-526, M21.4 part 4): armed through
// the alarm channel, one rings in TaskRingService at its time; Snooze arms
// it again and a resync leaves it; Start now and Not today end it and leave
// the choice for the app; the test alarm leaves none. Exact alarms and
// notifications: tool/device_tests.sh grants them. Android only; iPhone's
// AlarmKit task alarms were rung on the owner's phone (ED-529).
//
// For screenshots, `--dart-define=HOLD_RING=12` keeps the ringing screen up
// that many seconds and `--dart-define=MINIMAL=true` rings Minimal's
// screen. `--dart-define=ARM_FOR_REBOOT=true` only arms one 120 s out, for
// the host to reboot the emulator and see it ring after boot.
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'live_activity_test.dart' show waitUntil;
import 'support/cal_app.dart';

const _channel = MethodChannel('dottoday/alarm');
const _hold = int.fromEnvironment('HOLD_RING');
const _minimal = bool.fromEnvironment('MINIMAL');
const _forReboot = bool.fromEnvironment('ARM_FOR_REBOOT');

Future<String?> _ringing() => _channel.invokeMethod<String>('taskRingingId');

Future<Map<Object?, Object?>?> _stored(String id) async {
  final all = await _channel.invokeListMethod<Map<Object?, Object?>>(
    'taskStored',
  );
  return all?.where((a) => a['id'] == id).firstOrNull;
}

Future<List<Map<Object?, Object?>>> _events() async =>
    await _channel.invokeListMethod<Map<Object?, Object?>>('drainTaskEvents') ??
    const [];

// Each test alarm's task starts here: [_live] keeps it planned.
const _startMs = 1796000000000;

Map<String, Object> _alarm(String id, {required int inMs}) => {
  'id': id,
  'notificationId': id.hashCode,
  'occurrenceId': 'occ-$id',
  'fireAtMs': DateTime.now().millisecondsSinceEpoch + inMs,
  'sound': 'start_bells',
  'title': 'Deep work',
  'stop': 'Stop',
  'snooze': 'Snooze',
  'snoozeMin': 5,
  'line': 'until 10:30 AM · 1 h 30',
  'start': 'Start now',
  'snoozeFor': 'Snooze 5 min',
  'notToday': 'Not today',
  'minimal': _minimal,
  'taskStartMs': _startMs,
};

/// [ids]' tasks as still planned (M21.4 part 5).
List<String> _live(List<String> ids) => [
  for (final id in ids) 'occ-$id@$_startMs',
];

Future<void> _sync(
  List<Map<String, Object>> alarms, {
  List<String> live = const [],
}) => _channel.invokeMethod<Object>('syncTasks', {
  'alarms': alarms,
  'live': live,
});

Future<void> _perform(String action, String id) =>
    _channel.invokeMethod<void>('performTask', {'action': action, 'id': id});

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final android = defaultTargetPlatform == TargetPlatform.android;

  testWidgets('armed for a reboot', (tester) async {
    if (!android || !_forReboot) return;
    await startApp(tester);
    await _events();
    await _sync([_alarm('task:reboot', inMs: 120000)]);
    expect((await _stored('task:reboot'))?['state'], 'armed');
  });

  testWidgets('rings; Snooze re-arms and a resync keeps it; Not today ends it '
      'and leaves the choice for the app', (tester) async {
    if (!android || _forReboot) return;
    await startApp(tester);
    await _events();
    const id = 'task:9001';
    // The host's screenshot step locks the screen on this line, so the
    // full-screen intent opens the ringing screen (HOLD_RING).
    debugPrint('task_alarm: arming $id');
    await _sync([_alarm(id, inMs: _hold > 0 ? 6000 : 3000)]);
    await waitUntil(
      tester,
      () async => await _ringing() == id,
      timeout: const Duration(seconds: 30),
    );
    if (_hold > 0) await Future<void>.delayed(const Duration(seconds: _hold));

    await _perform('snooze', id);
    await waitUntil(tester, () async => await _ringing() == null);
    final snoozed = await _stored(id);
    expect(snoozed?['state'], 'snoozed');
    expect(
      snoozed?['fireAtMs'] as int,
      greaterThan(DateTime.now().millisecondsSinceEpoch + 4 * 60000),
    );
    // A resync keeps a snoozed alarm while its task is planned.
    await _sync(const [], live: _live([id]));
    expect(await _stored(id), isNotNull);
    expect(
      await _events(),
      isEmpty,
      reason: 'Snooze needs nothing from the app',
    );

    await _perform('notToday', id);
    expect(await _stored(id), isNull);
    expect(await _events(), [
      {'occurrenceId': 'occ-$id', 'kind': 'notToday'},
    ]);
  });

  testWidgets('Start now leaves "start"; the test alarm leaves nothing', (
    tester,
  ) async {
    if (!android || _forReboot || _hold > 0) return;
    await startApp(tester);
    await _events();
    const id = 'task:9002';
    await _sync([_alarm(id, inMs: 3000)]);
    await waitUntil(
      tester,
      () async => await _ringing() == id,
      timeout: const Duration(seconds: 30),
    );
    await _perform('start', id);
    await waitUntil(tester, () async => await _ringing() == null);
    expect(await _events(), [
      {'occurrenceId': 'occ-$id', 'kind': 'start'},
    ]);

    expect(
      await _channel.invokeMethod<bool>(
        'testTask',
        _alarm('task:test', inMs: 3000),
      ),
      isTrue,
    );
    await waitUntil(
      tester,
      () async => await _ringing() == 'task:test',
      timeout: const Duration(seconds: 30),
    );
    await _perform('start', 'task:test');
    expect(await _events(), isEmpty);
    expect(await _stored('task:test'), isNull);
  });

  testWidgets('a snoozed alarm whose task is done or moved ends at the next '
      'sync (M21.4 part 5)', (tester) async {
    if (!android || _forReboot || _hold > 0) return;
    await startApp(tester);
    await _events();
    const id = 'task:9003';
    await _sync([_alarm(id, inMs: 3000)]);
    await waitUntil(
      tester,
      () async => await _ringing() == id,
      timeout: const Duration(seconds: 30),
    );
    await _perform('snooze', id);
    await waitUntil(tester, () async => await _ringing() == null);
    expect((await _stored(id))?['state'], 'snoozed');
    await _sync(const []);
    expect(await _stored(id), isNull);
    expect(await _events(), isEmpty);
  });

  testWidgets('two at the same minute: the second waits, then rings once '
      'the first is answered (M21.4 part 5)', (tester) async {
    if (!android || _forReboot || _hold > 0) return;
    await startApp(tester);
    await _events();
    const first = 'task:9004';
    const second = 'task:9005';
    await _sync([_alarm(first, inMs: 3000), _alarm(second, inMs: 4000)]);
    await waitUntil(
      tester,
      () async => (await _stored(second))?['state'] == 'waiting',
      timeout: const Duration(seconds: 30),
    );
    expect(await _ringing(), first);
    await _perform('notToday', first);
    await waitUntil(tester, () async => await _ringing() == second);
    await _perform('start', second);
    await waitUntil(tester, () async => await _ringing() == null);
    expect(await _events(), [
      {'occurrenceId': 'occ-$first', 'kind': 'notToday'},
      {'occurrenceId': 'occ-$second', 'kind': 'start'},
    ]);
  });
}
