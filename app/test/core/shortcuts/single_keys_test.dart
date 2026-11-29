import 'package:dottoday/core/shortcuts/single_keys.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

Future<List<String>> _pump(WidgetTester tester) async {
  final ran = <String>[];
  await tester.pumpWidget(
    Directionality(
      textDirection: TextDirection.ltr,
      child: SingleKeys(
        web: true,
        bindings: {WebKeys.previous: () => ran.add('previous')},
        child: const Focus(autofocus: true, child: SizedBox()),
      ),
    ),
  );
  await tester.pump();
  return ran;
}

void main() {
  // ED-095: `[` alone steps back a day on the web.
  testWidgets('[ alone runs the single key', (tester) async {
    final ran = await _pump(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.bracketLeft, character: '[');
    expect(ran, ['previous']);
  });

  // M21 in Safari: ⌘[ is the browser's Back; the day must not step too.
  for (final modifier in [
    LogicalKeyboardKey.metaLeft,
    LogicalKeyboardKey.controlLeft,
    LogicalKeyboardKey.altLeft,
  ]) {
    testWidgets('${modifier.keyLabel} + [ leaves it to the browser', (
      tester,
    ) async {
      final ran = await _pump(tester);
      await tester.sendKeyDownEvent(modifier);
      await tester.sendKeyEvent(LogicalKeyboardKey.bracketLeft, character: '[');
      await tester.sendKeyUpEvent(modifier);
      expect(ran, isEmpty);
    });
  }
}
