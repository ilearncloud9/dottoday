import 'package:dottoday/app_shell.dart';
import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/shared/navigation/dot_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';

import '../../support/test_app.dart';

// M21.2 B2: at 2.0 Android's bar cut its names ("Calen", "Searc"). Then
// only the current place shows its name, as Material's selected-label-
// only bar does; the others are icons whose names are still spoken. The
// app's own fonts, so widths are real.

Future<void> _pump(
  WidgetTester tester,
  double scale, {
  int selected = 2,
}) async {
  tester.view
    ..physicalSize = const Size(412, 892)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(
    testApp(
      Builder(
        builder: (context) => DotShell(
          destinations: shellDestinations(context.l10n),
          selected: selected,
          onSelect: (_) {},
          onAdd: () {},
          addLabel: context.l10n.quickAddTooltip,
          body: const SizedBox.expand(),
        ),
      ),
    ),
  );
}

void main() {
  setUpAll(loadAppFonts);
  const names = ['Today', 'Inbox', 'Calendar', 'Settings'];

  testWidgets('at 100 % every place shows its name', (tester) async {
    await _pump(tester, 1);
    for (final name in names) {
      expect(find.text(name), findsOneWidget);
    }
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('at 200 % only the current place shows its name, whole', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await _pump(tester, 2);
    expect(find.text('Calendar'), findsOneWidget);
    final shown = tester.renderObject<RenderParagraph>(find.text('Calendar'));
    expect(shown.didExceedMaxLines, isFalse);
    expect(
      shown.size.width,
      greaterThanOrEqualTo(shown.getMaxIntrinsicWidth(double.infinity) - 0.5),
    );
    for (final other in ['Today', 'Inbox', 'Settings']) {
      expect(find.text(other), findsNothing);
      expect(find.bySemanticsLabel(RegExp(other)), findsWidgets);
    }
    semantics.dispose();
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  // Now and Settings select no tab: at 200 % every place is an icon.
  testWidgets('at 200 % with no tab selected, every place is an icon', (
    tester,
  ) async {
    await _pump(tester, 2, selected: -1);
    expect(tester.takeException(), isNull);
    for (final name in names) {
      expect(find.text(name), findsNothing);
    }
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));
}
