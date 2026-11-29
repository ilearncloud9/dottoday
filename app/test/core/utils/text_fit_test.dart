import 'package:dottoday/core/utils/text_fit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Runs [check] in a context at [scale] text, in the test font (every
/// letter 1 em wide: "23" at 10 px is 20 wide at 100 %).
Future<T> _at<T>(
  WidgetTester tester,
  double scale,
  T Function(BuildContext context) check,
) async {
  late T result;
  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(textScaler: TextScaler.linear(scale)),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Builder(
          builder: (context) {
            result = check(context);
            return const SizedBox();
          },
        ),
      ),
    ),
  );
  return result;
}

void main() {
  const style = TextStyle(fontSize: 10, height: 1);

  group('fitInCircle (M21.2 B1)', () {
    testWidgets('as drawn when the text fits the least side', (tester) async {
      final (side, scaler) = await _at(
        tester,
        1,
        (c) => fitInCircle(c, '23', style, least: 34, room: 50, inset: 4),
      );
      expect(side, 34);
      expect(scaler.scale(10), 10);
    });

    testWidgets('grows with the text up to the room', (tester) async {
      final (side, scaler) = await _at(
        tester,
        2,
        (c) => fitInCircle(c, '23', style, least: 34, room: 50, inset: 4),
      );
      // 40 wide at 200 %, plus 4 a side.
      expect(side, 48);
      expect(scaler.scale(10), 20);
    });

    testWidgets('past the room the text stops growing, whole', (tester) async {
      final (side, scaler) = await _at(
        tester,
        2,
        (c) => fitInCircle(c, '23', style, least: 34, room: 40, inset: 4),
      );
      expect(side, 40);
      // 32 of text room for "23": 16 a letter.
      expect(scaler.scale(10), closeTo(16, 0.01));
    });

    testWidgets('a tall line counts too', (tester) async {
      final (side, _) = await _at(
        tester,
        3,
        (c) => fitInCircle(c, '1', style, least: 20, room: 60, inset: 2),
      );
      // "1" is 30 wide and 30 tall at 300 %.
      expect(side, 34);
    });
  });

  group('wholeWordScaler (M21.2 F3)', () {
    testWidgets('keeps the text size when every word fits', (tester) async {
      final scaler = await _at(
        tester,
        2,
        (c) => wholeWordScaler(c, 'Two words', style, 200),
      );
      expect(scaler.scale(10), 20);
    });

    testWidgets('steps down just enough for the widest word', (tester) async {
      final scaler = await _at(
        tester,
        2,
        (c) => wholeWordScaler(c, 'Notifications', style, 130),
      );
      // 13 letters must fit 130: 10 a letter.
      expect(scaler.scale(10), closeTo(10, 0.01));
    });
  });
}
