import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// ED-512 (owner, from Structured): each suggestion has a brighter partner
// in dark mode; a colour mixed in Edit palette stays exactly as mixed.
void main() {
  test('a suggestion shows its partner in dark, itself in light', () {
    const plum = Color(0xFF974767);
    expect(appColourIn(plum, Brightness.light), plum);
    expect(appColourIn(plum, Brightness.dark), const Color(0xFFD54449));
    expect(
      appColourIn(AppColourSuggestion.mono.colour, Brightness.dark),
      const Color(0xFFFFFFFF),
    );
  });

  test('a mixed colour stays as mixed in both modes', () {
    const mixed = Color(0xFF5E2F4B);
    expect(appColourIn(mixed, Brightness.light), mixed);
    expect(appColourIn(mixed, Brightness.dark), mixed);
  });

  test('the dark theme draws a suggestion with its partner', () {
    final dark = DotTheme.forApp(Brightness.dark, accentHex: '#974767');
    final light = DotTheme.forApp(Brightness.light, accentHex: '#974767');
    expect(dark.extension<DotTheme>()!.colors.accent, const Color(0xFFD54449));
    expect(light.extension<DotTheme>()!.colors.accent, const Color(0xFF974767));
  });

  test('the pages: black and #F2F2F5, cards #1C1C1E and white', () {
    final dark = DotTheme.dark().extension<DotTheme>()!.colors;
    final light = DotTheme.light().extension<DotTheme>()!.colors;
    expect(dark.ground, const Color(0xFF000000));
    expect(dark.card, const Color(0xFF1C1C1E));
    expect(light.ground, const Color(0xFFF2F2F5));
    expect(light.card, const Color(0xFFFFFFFF));
  });

  test('every suggestion and partner has a distinct light value', () {
    final lights = {for (final s in AppColourSuggestion.values) s.colour};
    expect(lights.length, AppColourSuggestion.values.length);
  });
}
