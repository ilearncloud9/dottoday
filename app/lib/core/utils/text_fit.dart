import 'package:flutter/widgets.dart';

/// [style] as a [Text] draws it: over the [DefaultTextStyle], which gives
/// the app's font family; measured alone it fell back to another font.
TextStyle _drawn(BuildContext context, TextStyle style) =>
    DefaultTextStyle.of(context).style.merge(style);

/// Whether [text] in [style] fits [width] on one line at this context's
/// text size and direction. For layouts that change shape at large text
/// instead of breaking a word or shrinking it (accessibility-as-code: never
/// clamp the text scaler).
///
/// ```dart
/// textFitsOneLine(context, 'Wed', style, 40); // false at 200 %
/// ```
bool textFitsOneLine(
  BuildContext context,
  String text,
  TextStyle style,
  double width,
) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: _drawn(context, style)),
    textDirection: Directionality.of(context),
    textScaler: MediaQuery.textScalerOf(context),
    maxLines: 1,
  )..layout();
  final fits = painter.width <= width;
  painter.dispose();
  return fits;
}

/// The widest word of [text] fits [width] in [style]: a title wraps at its
/// spaces, so only a single word wider than the line breaks mid-word.
bool longestWordFits(
  BuildContext context,
  String text,
  TextStyle style,
  double width,
) => text
    .split(RegExp(r'\s+'))
    .where((w) => w.isNotEmpty)
    .every((w) => textFitsOneLine(context, w, style, width));

/// The width of [text] on one line in [style] at this context's text size.
double textWidth(BuildContext context, String text, TextStyle style) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: _drawn(context, style)),
    textDirection: Directionality.of(context),
    textScaler: MediaQuery.textScalerOf(context),
    maxLines: 1,
  )..layout();
  final width = painter.width;
  painter.dispose();
  return width;
}

/// The side of a circle that holds [text] whole on one line, and the text
/// scale to draw it at (ED-183, M21.2 B1). The circle grows with the text
/// from [least] up to [room]; past [room] the text stops growing instead
/// of breaking "23" over two clipped lines. [inset] is the space kept on
/// each side of the text; its height counts as well as its width.
///
/// ```dart
/// final (side, scaler) =
///     fitInCircle(context, '23', style, least: 34, room: 40, inset: 4);
/// ```
(double, TextScaler) fitInCircle(
  BuildContext context,
  String text,
  TextStyle style, {
  required double least,
  required double room,
  required double inset,
}) {
  final scaler = MediaQuery.textScalerOf(context);
  final painter = TextPainter(
    text: TextSpan(text: text, style: _drawn(context, style)),
    textDirection: Directionality.of(context),
    textScaler: scaler,
    maxLines: 1,
  )..layout();
  // The text's longer side: a tall line at large text is cut at the
  // bottom of a fixed circle just as a wide one is at its sides.
  final extent = painter.width > painter.height
      ? painter.width
      : painter.height;
  painter.dispose();
  final needed = extent + 2 * inset;
  // Never wider than the room, and as drawn at least, unless the room
  // itself is narrower (a picker's week).
  final most = room.isFinite ? room : needed;
  final side = needed.clamp(least < most ? least : most, most);
  if (needed <= side) return (side, scaler);
  final fontSize = _drawn(context, style).fontSize ?? 14;
  final fits =
      scaler.scale(fontSize) * (side - 2 * inset) / (needed - 2 * inset);
  return (side, TextScaler.linear(fits / fontSize));
}

/// The text scale at which the widest word of [text] fits [width]: this
/// context's own, or just enough smaller that no word breaks mid-word
/// (ED-183, M21.2 F3: "Reminder-s"). Titles wrap at their spaces; only a
/// single word wider than the line steps the size down.
///
/// ```dart
/// wholeWordScaler(context, 'Notifications', titleStyle, 300);
/// ```
TextScaler wholeWordScaler(
  BuildContext context,
  String text,
  TextStyle style,
  double width,
) {
  final scaler = MediaQuery.textScalerOf(context);
  if (!width.isFinite) return scaler;
  var widest = 0.0;
  for (final word in text.split(RegExp(r'\s+'))) {
    if (word.isEmpty) continue;
    final w = textWidth(context, word, style);
    if (w > widest) widest = w;
  }
  if (widest <= width) return scaler;
  final fontSize = _drawn(context, style).fontSize ?? 14;
  return TextScaler.linear(scaler.scale(fontSize) * width / widest / fontSize);
}
