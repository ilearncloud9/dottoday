import 'package:dottoday/shared/layout/scroll_away_header.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// M21.2 F1: at large text Today's header slides away as the day scrolls,
// so the day gets the screen; it comes back on the way up.

const _body = Key('body');

Future<ScrollController> _pump(
  WidgetTester tester,
  double scale, {
  int rows = 40,
}) async {
  tester.view
    ..physicalSize = const Size(390, 800)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final controller = ScrollController();
  addTearDown(controller.dispose);
  await tester.pumpWidget(
    MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(
          size: const Size(390, 800),
          textScaler: TextScaler.linear(scale),
        ),
        child: Scaffold(
          body: ScrollAwayHeader(
            header: const SizedBox(height: 300),
            body: ListView(
              key: _body,
              controller: controller,
              children: [
                for (var i = 0; i < rows; i++)
                  SizedBox(height: 60, child: Text('$i')),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  return controller;
}

double _bodyTop(WidgetTester tester) => tester.getTopLeft(find.byKey(_body)).dy;

void main() {
  testWidgets('at 200 % the header slides up with the day, then back', (
    tester,
  ) async {
    await _pump(tester, 2);
    expect(_bodyTop(tester), 300);
    await tester.drag(find.byKey(_body), const Offset(0, -200));
    await tester.pumpAndSettle();
    expect(_bodyTop(tester), lessThan(300));
    await tester.drag(find.byKey(_body), const Offset(0, -600));
    await tester.pumpAndSettle();
    expect(_bodyTop(tester), 0);
    // Scrolling back up brings it back at once, before the day's top.
    await tester.drag(find.byKey(_body), const Offset(0, 120));
    await tester.pumpAndSettle();
    expect(_bodyTop(tester), greaterThan(0));
  });

  testWidgets('at 100 % the header stays', (tester) async {
    await _pump(tester, 1);
    await tester.drag(find.byKey(_body), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(_bodyTop(tester), 300);
  });

  testWidgets("the day's own jump (to now) leaves it in view", (tester) async {
    final controller = await _pump(tester, 2);
    controller.jumpTo(800);
    await tester.pumpAndSettle();
    expect(_bodyTop(tester), 300);
  });

  // A short day ends before the header is gone: pulling on past its end
  // hides the rest, and the bounce back doesn't bring it back.
  for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
    testWidgets('a short day still hides it, ${platform.name}', (tester) async {
      debugDefaultTargetPlatformOverride = platform;
      try {
        await _pump(tester, 2, rows: 10);
        for (var i = 0; i < 4; i++) {
          await tester.drag(find.byKey(_body), const Offset(0, -300));
          await tester.pumpAndSettle();
        }
        expect(_bodyTop(tester), 0);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });
  }
}
