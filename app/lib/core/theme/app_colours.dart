import 'package:dottoday/core/theme/task_palette.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/widgets.dart' show Brightness;

/// App colour's suggestions (ED-161, E-G3-9b "app colour and theme";
/// values and dark partners from Structured, owner, ED-512), in order; the
/// current colour is always shown first. [colour] is stored and shown in
/// light mode; dark mode shows its brighter partner [dark].
enum AppColourSuggestion {
  blush(Color(0xFFF49F99), Color(0xFFF88E87)),
  peach(Color(0xFFFF9E74), Color(0xFFF27C49)),
  honey(Color(0xFFEAAA00), Color(0xFFFFC630)),
  sage(Color(0xFF91BF6C), Color(0xFF77B247)),
  duskBlue(Color(0xFF6185A8), Color(0xFF5E96CB)),
  pine(Color(0xFF228564), Color(0xFF07895D)),
  plum(Color(0xFF974767), Color(0xFFD54449)),
  inkNavy(Color(0xFF2C5073), Color(0xFF0268CB)),
  mono(Color(0xFF000000), Color(0xFFFFFFFF));

  const AppColourSuggestion(this.colour, this.dark);

  final Color colour;

  /// Its partner in dark mode: Plum turns red, Ink navy bright blue,
  /// Black white (ED-512).
  final Color dark;
}

/// [colour] as the app draws it in [brightness]: a suggestion's dark
/// partner in dark mode, any other colour exactly as picked (a colour
/// mixed in Edit palette stays as mixed, ED-512).
///
/// ```dart
/// appColourIn(AppColourSuggestion.plum.colour, Brightness.dark) // #D54449
/// ```
Color appColourIn(Color colour, Brightness brightness) {
  if (brightness == Brightness.light) return colour;
  for (final s in AppColourSuggestion.values) {
    if (s.colour == colour) return s.dark;
  }
  return colour;
}

/// The built-in accent nearest to [colour], written beside a custom
/// `accent_hex` so an older app shows a close accent and still saves
/// settings (ED-221).
///
/// ```dart
/// nearestAccent(const Color(0xFF2F7D5C)) // DotAccent.teal
/// ```
DotAccent nearestAccent(Color colour) {
  double distance(Color a) {
    final dr = a.r - colour.r;
    final dg = a.g - colour.g;
    final db = a.b - colour.b;
    return dr * dr + dg * dg + db * db;
  }

  return DotAccent.values.reduce(
    (best, a) => distance(a.light) < distance(best.light) ? a : best,
  );
}
