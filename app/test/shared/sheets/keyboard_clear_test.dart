import 'package:dottoday/shared/sheets/keyboard_clear.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<double> _padding(
  WidgetTester tester, {
  required double inset,
  required double height,
}) async {
  tester.view
    ..physicalSize = const Size(400, 800)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(
        size: const Size(400, 800),
        viewInsets: EdgeInsets.only(bottom: inset),
      ),
      child: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          height: height,
          child: const KeyboardClear(child: SizedBox.expand()),
        ),
      ),
    ),
  );
  await tester.pump();
  final pad = tester.widget<Padding>(
    find.descendant(
      of: find.byType(KeyboardClear),
      matching: find.byType(Padding),
    ),
  );
  return (pad.padding as EdgeInsets).bottom;
}

void main() {
  // Handoff box 211: a step or note under the keyboard scrolls above it.
  testWidgets('a full-height sheet ends at the keyboard', (tester) async {
    expect(await _padding(tester, inset: 300, height: 800), 300);
  });

  testWidgets('a popover above the keyboard keeps its size', (tester) async {
    expect(await _padding(tester, inset: 300, height: 400), 0);
  });

  testWidgets('it gives the room back when the keyboard goes', (tester) async {
    await _padding(tester, inset: 300, height: 800);
    expect(await _padding(tester, inset: 0, height: 800), 0);
  });
}
