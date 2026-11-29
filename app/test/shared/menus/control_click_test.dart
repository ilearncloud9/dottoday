import 'package:dottoday/shared/menus/control_click.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

Future<List<String>> _pump(WidgetTester tester) async {
  final ran = <String>[];
  await tester.pumpWidget(
    MaterialApp(
      home: Center(
        child: ControlClick(
          onMenu: (_) => ran.add('menu'),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => ran.add('tap'),
            child: const SizedBox(width: 200, height: 60),
          ),
        ),
      ),
    ),
  );
  return ran;
}

Future<void> _controlClick(WidgetTester tester) async {
  await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
  await tester.pump();
  await tester.tapAt(
    tester.getCenter(find.byType(ControlClick)),
    kind: PointerDeviceKind.mouse,
  );
  await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
  await tester.pump();
}

void main() {
  // Apple HIG, pointing devices: Control-click is the secondary click (M21).
  testWidgets('Mac: Control-click opens the menu, not the tap', (tester) async {
    final ran = await _pump(tester);
    await _controlClick(tester);
    expect(ran, ['menu']);
    await tester.tapAt(tester.getCenter(find.byType(ControlClick)));
    await tester.pump();
    expect(ran, ['menu', 'tap']);
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  testWidgets('elsewhere a Control-click is a click', (tester) async {
    final ran = await _pump(tester);
    await _controlClick(tester);
    expect(ran, ['tap']);
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
}
