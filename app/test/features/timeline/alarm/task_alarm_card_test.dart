// Goldens are baselined on macOS; CI runs them on a macOS runner (docs/09 M0.8).
@Tags(['golden'])
library;

import 'dart:async';

import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/domain/entities/occurrence.dart';
import 'package:dottoday/features/timeline/alarm/task_alarm_card.dart';
import 'package:dottoday/shared/sheets/app_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../../domain/fixtures.dart';
import '../../../support/a11y.dart';
import '../../../support/dot_golden.dart';

// ED-526 step 3: after a task alarm's Stop, the card over Today with Start
// now, Snooze 5 min and Not today.

Occurrence _deepWork() => occurrenceFixture().copyWith(
  title: 'Deep work',
  startUtc: DateTime.utc(2026, 12, 1, 9),
  durationMin: 90,
  tzId: 'UTC',
  colorKey: 'indigo',
  iconKey: 'target',
);

Future<TaskAlarmChoice?> Function() _open(
  BuildContext context, {
  bool use24h = false,
}) =>
    () => showAppSheet<TaskAlarmChoice>(
      context: context,
      builder: (_) => TaskAlarmCard(
        task: _deepWork(),
        location: tz.getLocation('UTC'),
        use24h: use24h,
        snoozeMinutes: 5,
      ),
    );

Future<Future<TaskAlarmChoice?>> _show(
  WidgetTester tester, {
  ThemeMode mode = ThemeMode.light,
}) async {
  tester.view
    ..physicalSize = const Size(390, 844)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  late BuildContext ctx;
  await tester.pumpWidget(
    MaterialApp(
      theme: DotTheme.light(),
      darkTheme: DotTheme.dark(),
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
  final result = _open(ctx)();
  await tester.pumpAndSettle();
  return result;
}

void main() {
  setUpAll(() async {
    tz_data.initializeTimeZones();
    await loadAppFonts();
  });

  testWidgets('shows the task, its time "· now" and the three choices', (
    tester,
  ) async {
    await _show(tester);
    expect(find.text('Deep work'), findsOneWidget);
    expect(find.text('9:00 AM – 10:30 AM · now'), findsOneWidget);
    expect(find.text('Start now'), findsOneWidget);
    expect(find.text('Snooze 5 min'), findsOneWidget);
    expect(find.text('Not today'), findsOneWidget);
  });

  for (final (label, choice) in [
    ('Start now', TaskAlarmChoice.start),
    ('Snooze 5 min', TaskAlarmChoice.snooze),
    ('Not today', TaskAlarmChoice.notToday),
  ]) {
    testWidgets('$label answers ${choice.name}', (tester) async {
      final result = await _show(tester);
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(await result, choice);
    });
  }

  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('meets the a11y guidelines (${mode.name})', (tester) async {
      await _show(tester, mode: mode);
      await expectA11yGuidelines(tester);
    });
  }

  goldenMatrix(
    'task_alarm_card',
    height: 560,
    a11yVariants: true,
    act: (tester) => tester.tap(find.text('open')),
    build: (_) => Builder(
      builder: (context) => Center(
        child: TextButton(
          onPressed: () => unawaited(_open(context)()),
          child: const Text('open'), // l10n-ignore: test fixture
        ),
      ),
    ),
  );
}
