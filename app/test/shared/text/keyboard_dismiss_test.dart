import 'package:dottoday/shared/text/keyboard_dismiss.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/test_app.dart';

/// ED-523: the keyboard goes away on a tap outside the field and on a
/// scroll, on iPhone and Android as on the web.
void main() {
  final phones = TargetPlatformVariant.only(TargetPlatform.iOS)
    ..values.add(TargetPlatform.android);
  late FocusNode node;

  Future<void> pump(WidgetTester tester) async {
    node = FocusNode();
    addTearDown(node.dispose);
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      testApp(
        KeyboardDismiss(
          child: Scaffold(
            body: ListView(
              children: [
                TextField(
                  focusNode: node,
                  decoration: const InputDecoration(
                    suffixIcon: Icon(Icons.clear, key: Key('clear')),
                  ),
                ),
                for (var i = 0; i < 40; i++)
                  SizedBox(
                    height: 60,
                    child: Text('row $i'), // l10n-ignore: test fixture
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(node.hasFocus, isTrue);
  }

  testWidgets('a tap outside the field closes the keyboard', (tester) async {
    await pump(tester);
    await tester.tapAt(const Offset(200, 400));
    await tester.pump();
    expect(node.hasFocus, isFalse);
  }, variant: phones);

  testWidgets('a tap on the field or its own button keeps it', (tester) async {
    await pump(tester);
    await tester.tap(find.byType(TextField));
    await tester.tap(find.byKey(const Key('clear')));
    await tester.pump();
    expect(node.hasFocus, isTrue);
  }, variant: phones);

  testWidgets('scrolling the page closes the keyboard', (tester) async {
    await pump(tester);
    await tester.drag(find.text('row 5'), const Offset(0, -200));
    await tester.pump();
    expect(node.hasFocus, isFalse);
  }, variant: phones);
}
