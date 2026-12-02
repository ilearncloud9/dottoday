import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/domain/entities/alert.dart';
import 'package:dottoday/domain/entities/enums.dart';
import 'package:dottoday/features/timeline/state/task_text.dart';
import 'package:dottoday/shared/pickers/alerts/task_alarm.dart';
import 'package:dottoday/shared/sheets/app_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/a11y.dart';

// ED-526: the first-time explainer and the alarm's words.

Future<Future<bool?>> _explain(
  WidgetTester tester,
  AlarmRingLine? line, {
  ThemeMode mode = ThemeMode.light,
  TargetPlatform platform = TargetPlatform.iOS,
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
    builder: (_) => TaskAlarmExplain(line: line),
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
}
