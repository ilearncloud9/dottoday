import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/core/utils/text_fit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// One choice of a few, in each platform's own segmented control (owner,
/// native pass): iOS's sliding segmented control on iPhone, iPad and the
/// Mac; Material 3's segmented button on Android and the web (with the
/// check-free selected look of E-G4-7-States D from the theme).
class DotSegmented<T extends Object> extends StatelessWidget {
  const DotSegmented({
    required this.segments,
    required this.selected,
    required this.onChanged,
    super.key,
  });

  /// Each value and its label, in order.
  final List<(T, String)> segments;
  final T selected;

  /// Called with a newly picked value (not the one already picked).
  final ValueChanged<T> onChanged;

  void _pick(T? v) {
    if (v != null && v != selected) onChanged(v);
  }

  @override
  Widget build(BuildContext context) {
    if (appleApp(context)) {
      final t = DotTheme.of(context);
      return CupertinoSlidingSegmentedControl<T>(
        groupValue: selected,
        onValueChanged: _pick,
        children: {
          for (final (v, label) in segments)
            v: ConstrainedBox(
              // 48 to touch on iPhone and iPad (the a11y check takes 48)
              // (M20.1: the Calendar's Month · Week was 28).
              constraints: BoxConstraints(
                minHeight: touchApp(context) ? DotTouch.android : 0,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: DotSpace.s,
                  vertical: DotSpace.xs,
                ),
                child: Center(
                  widthFactor: 1,
                  // Ink, not the muted meta colour: on the dark thumb the
                  // muted label was 3.3:1 (M20.7 Appearance a11y check).
                  child: Text(
                    label,
                    style: t.styles.rowMeta.copyWith(color: t.colors.ink),
                  ),
                ),
              ),
            ),
        },
      );
    }
    return LayoutBuilder(
      builder: (context, box) => SegmentedButton<T>(
        // At large text a label wider than its share would break
        // ("Everythin-g", M21.2 F5): the choices stack instead.
        direction: _fitsSide(context, box.maxWidth)
            ? Axis.horizontal
            : Axis.vertical,
        segments: [
          for (final (v, label) in segments)
            ButtonSegment(value: v, label: Text(label)),
        ],
        selected: {selected},
        showSelectedIcon: false,
        onSelectionChanged: (s) => _pick(s.single),
      ),
    );
  }

  /// Whether every label fits its equal share of [width] on one line,
  /// inside Material's 12 side padding and the 1 px outline.
  bool _fitsSide(BuildContext context, double width) {
    if (!width.isFinite) return true;
    final style = Theme.of(context).textTheme.labelLarge ?? const TextStyle();
    final room = width / segments.length - 2 * DotSpace.m - 2;
    return segments.every((s) => textFitsOneLine(context, s.$2, style, room));
  }
}
