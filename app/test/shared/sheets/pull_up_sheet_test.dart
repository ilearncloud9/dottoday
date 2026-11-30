import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/data/layout/frosted_chrome.dart';
import 'package:dottoday/data/layout/native_sheet_glass.dart';
import 'package:dottoday/shared/dot/solid_chrome.dart';
import 'package:dottoday/shared/sheets/pull_up_sheet.dart';
import 'package:dottoday/shared/sheets/sheet_glass.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/test_app.dart';

/// The floating glass pull-up sheet (ED-513): iPhone and the web float on
/// glass, iOS's own where the app has it; Android keeps its solid
/// Material sheet; Reduce Transparency turns the glass solid.
void main() {
  final ios = TargetPlatformVariant.only(TargetPlatform.iOS);
  final android = TargetPlatformVariant.only(TargetPlatform.android);

  Future<void> open(
    WidgetTester tester, {
    bool native = false,
    bool frosted = false,
    bool reduce = false,
  }) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          nativeSheetGlassProvider.overrideWith((_) async => native),
          frostedChromeProvider.overrideWith((_) async => frosted),
        ],
        child: Consumer(
          builder: (context, ref, _) {
            // Loaded before the sheet opens, as the app shell does.
            ref
              ..watch(nativeSheetGlassProvider)
              ..watch(frostedChromeProvider);
            return ReduceTransparencyScope(
              on: reduce,
              child: testApp(
                Scaffold(
                  body: Builder(
                    builder: (context) => TextButton(
                      onPressed: () => showPullUpSheet<void>(
                        context: context,
                        builder: (_) => const SizedBox(
                          height: 200,
                          child: Text('body'), // l10n-ignore: test fixture
                        ),
                      ),
                      child: const Text('open'), // l10n-ignore: test fixture
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('iPhone: the sheet floats 8 in from the sides and bottom', (
    tester,
  ) async {
    await open(tester);
    final card = tester.getRect(
      find
          .descendant(
            of: find.byType(SheetGlass),
            matching: find.byType(DecoratedBox),
          )
          .first,
    );
    expect(card.left, DotRadii.floatingSheetInset);
    expect(card.right, 390 - DotRadii.floatingSheetInset);
    expect(card.bottom, 844 - DotRadii.floatingSheetInset);
    // Material's own surface and handle are gone: the glass draws both.
    final sheet = tester.widget<BottomSheet>(find.byType(BottomSheet));
    expect(sheet.backgroundColor, Colors.transparent);
    expect(sheet.showDragHandle, isFalse);
    expect(find.byType(BackdropFilter), findsOneWidget);
    expect(find.byType(UiKitView), findsNothing);
  }, variant: ios);

  testWidgets(
    "with the app's native glass, iOS's view sits behind, unclipped",
    (tester) async {
      await open(tester, native: true);
      final view = find.byType(UiKitView);
      expect(view, findsOneWidget);
      // A Flutter clip would mask the effect view and stop its blur.
      expect(
        find.ancestor(of: view, matching: find.byType(ClipRRect)),
        findsNothing,
      );
      expect(
        find.ancestor(of: view, matching: find.byType(IgnorePointer)),
        findsWidgets,
      );
      expect(find.byType(BackdropFilter), findsNothing);
    },
    variant: ios,
  );

  testWidgets('Reduce Transparency: a solid sheet, no glass', (tester) async {
    await open(tester, native: true, reduce: true);
    expect(find.byType(SheetGlass), findsOneWidget);
    expect(find.byType(UiKitView), findsNothing);
    expect(find.byType(BackdropFilter), findsNothing);
  }, variant: ios);

  testWidgets('the grabber closes the sheet for a screen reader', (
    tester,
  ) async {
    await open(tester);
    expect(find.bySemanticsLabel('Dismiss'), findsOneWidget);
    tester.semantics.tap(find.semantics.byLabel('Dismiss'));
    await tester.pumpAndSettle();
    expect(find.text('body'), findsNothing);
  }, variant: ios);

  testWidgets('Android: the solid Material sheet with its handle', (
    tester,
  ) async {
    await open(tester);
    expect(find.byType(SheetGlass), findsNothing);
    final sheet = tester.widget<BottomSheet>(find.byType(BottomSheet));
    expect(sheet.showDragHandle, isTrue);
    expect(find.byType(BackdropFilter), findsNothing);
  }, variant: android);

  testWidgets('Android 12+: the screen behind the sheet blurs', (
    tester,
  ) async {
    await open(tester, frosted: true);
    expect(find.byType(SheetGlass), findsNothing);
    expect(find.byType(BackdropFilter), findsOneWidget);
  }, variant: android);
}
