import 'package:dottoday/core/theme/contrast.dart';
import 'package:dottoday/core/theme/dot_colors.dart';
import 'package:dottoday/core/theme/task_palette.dart';
import 'package:dottoday/core/theme/tokens.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

/// ED-155 (handoff § G3-9): every named task colour's ahead ring reaches
/// 3:1 on the light card #FFFFFF and ground #F2F2F5 (ED-512), and amber's done dot
/// carries an ink tick (white on amber is under 3:1).
void main() {
  const light = DotPalette.light;

  for (final c in TaskColor.values) {
    test('${c.key}: the ahead ring is 3:1 or more on card and ground', () {
      expect(light.card, const Color(0xFFFFFFFF));
      expect(light.ground, const Color(0xFFF2F2F5));
      expect(contrastRatio(c.ring, light.card), greaterThanOrEqualTo(3));
      expect(contrastRatio(c.ring, light.ground), greaterThanOrEqualTo(3));
    });
  }

  test("amber's done dot has an ink tick, at 3:1 or more on its fill", () {
    final colors = DotColors.light();
    final amber = TaskPalette.resolve(colors)[TaskColor.amber];
    expect(amber.check, colors.ink);
    expect(contrastRatio(amber.check, amber.color), greaterThanOrEqualTo(3));
  });
}
