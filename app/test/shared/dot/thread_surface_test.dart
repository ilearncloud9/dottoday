import 'package:dottoday/core/theme/contrast.dart';
import 'package:dottoday/core/theme/tokens.dart';
import 'package:dottoday/shared/dot/thread_surface.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/test_app.dart';

/// ED-179: the dark thread on the ground is #6B6369 (3.15:1); on the
/// Workspace's canvas and cards #7B7279 (3.32:1), because #6B6369 there
/// is 2.65:1. Light keeps one thread colour.
void main() {
  Future<(Color, Color)> colours(WidgetTester tester, ThemeMode mode) async {
    late Color ground;
    late Color raised;
    await tester.pumpWidget(
      testApp(
        Column(
          children: [
            Builder(
              builder: (context) {
                ground = threadColor(context);
                return const SizedBox();
              },
            ),
            RaisedSurface(
              child: Builder(
                builder: (context) {
                  raised = threadColor(context);
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
        themeMode: mode,
      ),
    );
    return (ground, raised);
  }

  testWidgets('dark: the ground keeps #6B6369, a raised surface #7B7279', (
    tester,
  ) async {
    final (ground, raised) = await colours(tester, ThemeMode.dark);
    expect(ground, const Color(0xFF6B6369));
    expect(raised, const Color(0xFF7B7279));
  });

  testWidgets('light: one thread colour', (tester) async {
    final (ground, raised) = await colours(tester, ThemeMode.light);
    expect(raised, ground);
  });

  test('every dark thread reaches 3:1 on the surface it is drawn on', () {
    const p = DotPalette.dark;
    expect(contrastRatio(p.threadAhead, p.ground), greaterThanOrEqualTo(3));
    expect(contrastRatio(p.threadOnRaised, p.canvas), greaterThanOrEqualTo(3));
    expect(contrastRatio(p.threadOnRaised, p.card), greaterThanOrEqualTo(3));
  });
}
