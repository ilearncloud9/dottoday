import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/data/devices/device_identity.dart';
import 'package:dottoday/data/devices/device_providers.dart';
import 'package:dottoday/data/notifications/permission_providers.dart';
import 'package:dottoday/data/profile/profile_providers.dart';
import 'package:dottoday/domain/devices/device.dart';
import 'package:dottoday/domain/entities/alert.dart';
import 'package:dottoday/domain/entities/enums.dart';
import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/domain/notifications/alarm_capabilities.dart';
import 'package:dottoday/features/timeline/state/task_text.dart';
import 'package:dottoday/shared/pickers/alerts/task_alarm.dart';
import 'package:dottoday/shared/sheets/app_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../domain/fixtures.dart';
import '../../support/a11y.dart';
import '../../support/timeline_fakes.dart';

// ED-526: the first-time explainer and the alarm's words.

Future<Future<bool?>> _explain(
  WidgetTester tester,
  AlarmRingLine? line, {
  ThemeMode mode = ThemeMode.light,
  TargetPlatform platform = TargetPlatform.iOS,
  bool reread = false,
}) async {
  tester.view
    ..physicalSize = const Size(390, 844)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  late BuildContext ctx;
  await tester.pumpWidget(
    MaterialApp(
      theme: DotTheme.light().copyWith(platform: platform),
      darkTheme: DotTheme.dark().copyWith(platform: platform),
      themeMode: mode,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (c) {
          ctx = c;
          return const Scaffold();
        },
      ),
    ),
  );
  final result = showAppSheet<bool>(
    context: ctx,
    title: ctx.l10n.taskAlarmExplainTitle,
    builder: (_) => TaskAlarmExplain(line: line, reread: reread),
  );
  await tester.pumpAndSettle();
  return result;
}

void main() {
  testWidgets('says what happens, then Make it an alarm says yes', (
    tester,
  ) async {
    final result = await _explain(tester, const RingsHere());
    expect(find.text('Make this an alarm?'), findsOneWidget);
    expect(
      find.text(
        'This alert will ring like an alarm, even on silent and in Focus.',
      ),
      findsOneWidget,
    );
    expect(find.text('Alarms ring on this device.'), findsOneWidget);
    await tester.tap(find.text('Make it an alarm'));
    await tester.pumpAndSettle();
    expect(await result, isTrue);
  });

  testWidgets('Keep it a notification says no', (tester) async {
    final result = await _explain(tester, const RingsElsewhere('iPhone'));
    expect(
      find.text("Alarms ring on your iPhone. Here it's a notification."),
      findsOneWidget,
    );
    await tester.tap(find.text('Keep it a notification'));
    await tester.pumpAndSettle();
    expect(await result, isFalse);
  });

  testWidgets('an iPhone on iOS 16–25 gets the loud alert wording', (
    tester,
  ) async {
    final result = await _explain(tester, const RingsHere(loud: true));
    for (final text in [
      'This alert will play a longer, louder sound that gets through most '
          'Focus modes.',
      "This iPhone can't ring through silent: on silent it vibrates. "
          'iOS 26 rings like a real alarm.',
      'Change it back on this alert, or turn task alarms off in Settings › '
          'Reminders.',
      'Keep it a notification',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    expect(
      find.text(
        'This alert will ring like an alarm, even on silent and in '
        'Focus.',
      ),
      findsNothing,
    );
    await tester.tap(find.text('Make it a loud alert'));
    await tester.pumpAndSettle();
    expect(await result, isTrue);
  });

  testWidgets("Android: the board's lines, all three choices on the alarm", (
    tester,
  ) async {
    await _explain(tester, const RingsHere(), platform: TargetPlatform.android);
    for (final text in [
      'This alert will ring like an alarm and fill the screen, even in Do '
          'Not Disturb.',
      'It keeps ringing until you stop it or snooze it, with Start, Snooze '
          'and Not today right there.',
      'Alarms ring on this device.',
      'Make it an alarm',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    expect(find.textContaining('Dottoday opens on the task'), findsNothing);
  });

  testWidgets('read again from the page: the lines with Done only (M21.4)', (
    tester,
  ) async {
    await _explain(tester, const RingsHere(), reread: true);
    expect(find.textContaining('Dottoday opens on the task'), findsOneWidget);
    expect(find.text('Make it an alarm'), findsNothing);
    expect(find.text('Keep it a notification'), findsNothing);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Done'), findsNothing);
  });

  testWidgets('the line names what keeps it from ringing (M21.4)', (
    tester,
  ) async {
    late AppLocalizations l10n;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) {
            l10n = context.l10n;
            return const SizedBox();
          },
        ),
      ),
    );
    String line(AlarmBlocker b) => alarmRingText(l10n, RingsHereBlocked(b));
    expect(
      line(AlarmBlocker.alarmsDenied),
      'Alarms are off for Dottoday in Settings, so this arrives as a '
      'notification.',
    );
    expect(
      line(AlarmBlocker.exactAlarmDenied),
      'Alarms & reminders is off, so this arrives as a notification.',
    );
    expect(
      line(AlarmBlocker.permissionDenied),
      "Notifications are off, so this can't ring.",
    );
    expect(
      taskAlarmsBlockedText(
        l10n,
        const RingsHereBlocked(AlarmBlocker.fullScreenIntentRevoked),
      ),
      'Full-screen alarms are off, so alerts set to Alarm arrive as '
      'notifications.',
    );
    expect(
      taskAlarmsBlockedText(
        l10n,
        const RingsElsewhere('iPhone', alarmsOff: true),
      ),
      'Alarms off for Dottoday · fix it on the iPhone',
    );
    expect(taskAlarmsBlockedText(l10n, const RingsElsewhere('iPhone')), isNull);
    expect(taskAlarmsBlockedText(l10n, const RingsHere(loud: true)), isNull);
  });

  test('the blocker: the first but an older iPhone\'s loud alert', () {
    expect(
      taskAlarmBlocker(
        const AlarmCapabilities(AlarmTier.timeSensitive, [
          AlarmBlocker.osTooOld,
        ]),
      ),
      isNull,
    );
    expect(
      taskAlarmBlocker(
        const AlarmCapabilities(AlarmTier.none, [
          AlarmBlocker.alarmsDenied,
          AlarmBlocker.permissionDenied,
        ]),
      ),
      AlarmBlocker.alarmsDenied,
    );
    expect(taskAlarmBlocker(const AlarmCapabilities(AlarmTier.alarm)), isNull);
  });

  testWidgets('meets a11y guidelines in both themes', (tester) async {
    for (final mode in [ThemeMode.light, ThemeMode.dark]) {
      await _explain(tester, const RingsHere(), mode: mode);
      await expectA11yGuidelines(tester);
    }
  });

  testWidgets('the task sheet names an alarm alert', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Text(
            alertsText(context.l10n, const [
              Alert(kind: AlertKind.before, offsetMin: 10),
              Alert(kind: AlertKind.atStart, alarm: true),
            ]),
          ),
        ),
      ),
    );
    expect(find.text('10 min before · at start (alarm)'), findsOneWidget);
  });

  group('a second iPhone (M21.4)', () {
    Future<(Future<bool>, FakeAlarmGateway)> pick(
      WidgetTester tester, {
      required bool askable,
    }) async {
      final gateway = FakeAlarmGateway();
      final caps = AlarmCapabilities(AlarmTier.timeSensitive, const [
        AlarmBlocker.alarmsDenied,
      ], askable);
      final container = ProviderContainer(
        overrides: [
          currentProfileProvider.overrideWith(
            (ref) => Stream.value(
              profileFixture().copyWith(
                settings: const Settings(taskAlarmsExplained: true),
              ),
            ),
          ),
          alarmCapabilitiesNowProvider.overrideWith((ref) async => caps),
          alarmGatewayProvider.overrideWithValue(gateway),
          deviceIdentityProvider.overrideWithValue(
            DeviceIdentity(
              read: (_) async => null,
              write: (_, _) async {},
              form: DeviceForm.phone,
            ),
          ),
        ],
      );
      addTearDown(container.dispose);
      // The profile stream's first value, read synchronously later.
      container.listen(currentProfileProvider, (_, _) {});
      late BuildContext ctx;
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            theme: DotTheme.light(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Builder(
              builder: (c) {
                ctx = c;
                return const Scaffold();
              },
            ),
          ),
        ),
      );
      await tester.pump();
      final result = confirmTaskAlarm(ctx);
      await tester.pumpAndSettle();
      return (result, gateway);
    }

    testWidgets('never asked here: one short sheet, then iOS asks', (
      tester,
    ) async {
      final (result, gateway) = await pick(tester, askable: true);
      expect(find.text('Let this iPhone ring alarms?'), findsOneWidget);
      expect(find.text('Make this an alarm?'), findsNothing);
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(await result, isTrue);
      expect(gateway.promptOnlyRequests, 1);
    });

    testWidgets('Not now keeps it a notification and asks nothing', (
      tester,
    ) async {
      final (result, gateway) = await pick(tester, askable: true);
      await tester.tap(find.text('Not now'));
      await tester.pumpAndSettle();
      expect(await result, isFalse);
      expect(gateway.authorizationRequests, 0);
    });

    testWidgets('already asked here: no sheet', (tester) async {
      final (result, _) = await pick(tester, askable: false);
      expect(find.text('Let this iPhone ring alarms?'), findsNothing);
      expect(await result, isTrue);
    });
  });
}
