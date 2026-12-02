import 'package:dottoday/core/router/app_routes.dart';
import 'package:dottoday/domain/entities/alert.dart';
import 'package:dottoday/domain/entities/enums.dart';
import 'package:dottoday/domain/entities/occurrence.dart';
import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/domain/notifications/alarm_capabilities.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tz_data;

import '../../domain/fixtures.dart';
import '../../support/timeline_fakes.dart';
import 'settings_harness.dart';

// Settings › Reminders › Task alarms (ED-526 step 4, ED-530): the row opens
// the page; the switch, Alarm sound ("Same as Wake Up" first), Vary the
// sound, Snooze length and the test alarm, each from Wake Up's rows.

const _settings = Settings(use24h: true);

/// Two tasks ahead with an alert set to Alarm, one with two.
List<Occurrence> _rows() => [
  for (final (i, alerts) in [
    const [Alert(kind: AlertKind.atStart, alarm: true)],
    const [
      Alert(kind: AlertKind.before, offsetMin: 10),
      Alert(kind: AlertKind.atEnd, alarm: true),
    ],
  ].indexed)
    occurrenceFixture().copyWith(
      id: '01928c3e-0000-7000-8000-0000000000c$i',
      userId: testUserId,
      startUtc: DateTime.utc(2026, 10, 21, 10 + i),
      tzId: 'UTC',
      alerts: alerts,
    ),
];

Future<SettingsHarness> _pump(
  WidgetTester tester, {
  Settings settings = _settings,
  SettingsPage page = SettingsPage.taskAlarms,
  FakeAlarmGateway? gateway,
  List<Occurrence> rows = const [],
}) => pumpSettings(
  tester,
  settings: settings,
  location: AppRoutes.settingsPage(page),
  alarmGateway: gateway,
  rows: rows,
);

Future<void> _tap(WidgetTester tester, String text) async {
  await tester.ensureVisible(find.text(text).last);
  await tester.tap(find.text(text).last);
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(tz_data.initializeTimeZones);

  testWidgets('Reminders: the row counts what rings and opens the page', (
    tester,
  ) async {
    await _pump(tester, page: SettingsPage.reminders, rows: _rows());
    expect(find.text('2 alerts ring'), findsOneWidget);
    await _tap(tester, 'Task alarms');
    for (final row in [
      'Ring alerts set to Alarm',
      'Alarm sounds on',
      'Alarm sound',
      'Same as Wake Up',
      'Vary the sound',
      'Snooze length',
      '5 min',
      'Send a test alarm',
      'Off: alerts set to Alarm arrive as notifications, and keep their '
          'choice. Quiet hours never silence an alarm you set.',
    ]) {
      expect(find.text(row), findsOneWidget, reason: row);
    }
  });

  testWidgets('none set: "No alerts ring yet"', (tester) async {
    await _pump(tester);
    expect(find.text('No alerts ring yet'), findsOneWidget);
  });

  testWidgets('off: the switch, the test and the footer only', (tester) async {
    final h = await _pump(tester);
    await _tap(tester, 'Ring alerts set to Alarm');
    expect((await storedSettings(h)).taskAlarms, isFalse);
    for (final row in ['Alarm sound', 'Vary the sound', 'Snooze length']) {
      expect(find.text(row), findsNothing, reason: row);
    }
    expect(find.text('Send a test alarm'), findsOneWidget);
  });

  testWidgets('Reminders reads Off with no count while off', (tester) async {
    await _pump(
      tester,
      page: SettingsPage.reminders,
      settings: _settings.copyWith(taskAlarms: false),
      rows: _rows(),
    );
    expect(find.text('2 alerts ring'), findsNothing);
  });

  testWidgets('Alarm sound: a pick, then Same as Wake Up again', (
    tester,
  ) async {
    final h = await _pump(tester);
    await _tap(tester, 'Alarm sound');
    await _tap(tester, 'Soft bells');
    expect((await storedSettings(h)).taskAlarmSoundId, 'start.bells');
    await _tap(tester, 'Same as Wake Up');
    expect((await storedSettings(h)).taskAlarmSoundId, isNull);
  });

  testWidgets('Snooze length: 5, 10 or 15 min', (tester) async {
    final h = await _pump(tester);
    await _tap(tester, 'Snooze length');
    expect(find.text('9 min'), findsNothing, reason: "Wake Up's only");
    await _tap(tester, '15 min');
    expect((await storedSettings(h)).taskAlarmSnoozeMin, 15);
  });

  testWidgets("Vary the sound: its own switch and set, not Wake Up's", (
    tester,
  ) async {
    final h = await _pump(tester);
    await _tap(tester, 'Vary the sound');
    await _tap(tester, 'Vary the sound');
    final s = await storedSettings(h);
    expect(s.taskAlarmVarySound, isTrue);
    expect(s.wakeUpVarySound, isFalse);
    await _tap(tester, 'Rain');
    expect(
      (await storedSettings(h)).taskAlarmRotationIds,
      contains('start.rain'),
    );
  });

  testWidgets('the test is a real task alarm through the gateway', (
    tester,
  ) async {
    final gateway = FakeAlarmGateway();
    await _pump(tester, gateway: gateway);
    await _tap(tester, 'Send a test alarm');
    await _tap(tester, 'Send');
    final test = gateway.taskTests.single;
    expect(test.id, 'task:test');
    expect(test.title, 'Test alarm');
    expect(test.snoozeMinutes, 5);
  });

  testWidgets('How task alarms work reopens the explainer with Done (M21.4)', (
    tester,
  ) async {
    await _pump(tester);
    await _tap(tester, 'How task alarms work');
    expect(
      find.textContaining('keeps ringing until you stop it'),
      findsOneWidget,
    );
    expect(find.text('Make it an alarm'), findsNothing);
    await _tap(tester, 'Done');
    expect(
      find.textContaining('keeps ringing until you stop it'),
      findsNothing,
    );
  });

  testWidgets('alarms off here: the card says so and Allow fixes it (M21.4)', (
    tester,
  ) async {
    final gateway = FakeAlarmGateway(
      const AlarmCapabilities(AlarmTier.timeSensitive, [
        AlarmBlocker.alarmsDenied,
      ]),
    );
    await _pump(tester, gateway: gateway);
    expect(
      find.text(
        'Alarms are off for Dottoday in Settings, so alerts set to Alarm '
        'arrive as notifications.',
      ),
      findsOneWidget,
    );
    await _tap(tester, 'Allow');
    expect(gateway.fixed, [AlarmBlocker.alarmsDenied]);
  });

  testWidgets('nothing in the way: no card', (tester) async {
    await _pump(tester, gateway: FakeAlarmGateway());
    expect(find.text('Allow'), findsNothing);
  });
}
