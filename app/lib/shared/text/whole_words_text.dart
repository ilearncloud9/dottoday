import 'package:dottoday/core/utils/text_fit.dart';
import 'package:flutter/widgets.dart';

/// A title that wraps only between words: when one word is wider than the
/// line at a large text size, the title steps down just enough for that
/// word to fit, rather than breaking it ("Reminder-s", M21.2 F3, ED-183).
class WholeWordsText extends StatelessWidget {
  const WholeWordsText(
    this.text, {
    required this.style,
    this.textAlign,
    this.maxLines,
    super.key,
  });

  final String text;
  final TextStyle style;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) => Text(
      text,
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      textScaler: wholeWordScaler(context, text, style, box.maxWidth),
    ),
  );
}
