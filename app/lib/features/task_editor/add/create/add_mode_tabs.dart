import 'package:dottoday/core/editing/add_modes.dart';
import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/layout/app_layout.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/core/utils/text_fit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Task · Brain dump · Routine: the native control on each platform.
class AddModeTabs extends StatelessWidget {
  const AddModeTabs({
    required this.mode,
    required this.onMode,
    this.popover = false,
    this.touch = true,
    super.key,
  });

  final AddMode mode;
  final ValueChanged<AddMode> onMode;

  /// The Mac and web popover's tabs (E-R2-36): the sliding control on
  /// both, at the Workspace's tab size (28 tall, 12/500).
  final bool popover;

  /// Touch-sized segments (48, the floor every touch target meets); the
  /// popover's pointer tabs are 28 (E-R2-36).
  final bool touch;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final labels = {
      AddMode.task: l10n.createTabTask,
      AddMode.brainDump: l10n.dumpTitle,
      AddMode.routine: l10n.routineDropTitle,
    };
    if (!popover && DotIdiom.of(context) == DotIdiom.material) {
      return LayoutBuilder(
        builder: (context, box) => SegmentedButton<AddMode>(
          // Material's check, unless it would push a label onto a second
          // line (ED-183: controls never wrap); the tonal fill still marks
          // the pick.
          showSelectedIcon: _checkFits(context, labels.values, box.maxWidth),
          segments: [
            for (final m in AddMode.values)
              ButtonSegment(value: m, label: Text(labels[m]!)),
          ],
          selected: {mode},
          onSelectionChanged: (s) => onMode(s.first),
        ),
      );
    }
    final children = {
      for (final m in AddMode.values)
        m: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: touch ? DotTouch.android : DotSize.popoverPill,
          ),
          child: Center(
            widthFactor: 1,
            child: Text(
              labels[m]!,
              style: popover ? DotTheme.of(context).styles.viewTab : null,
            ),
          ),
        ),
    };
    void pick(AddMode? m) {
      if (m != null) onMode(m);
    }

    if (!popover) {
      // At large text a label wider than its equal share ("Brain dump")
      // would be cut: the tabs take their own widths and scroll sideways
      // instead (M21.2 F4).
      return LayoutBuilder(
        builder: (context, box) {
          // Only at large text: the drawn layout stays as it is below.
          final large =
              MediaQuery.textScalerOf(context).scale(1) > AppLayout.largeText;
          final share = box.maxWidth / labels.length - 2 * DotSpace.m;
          final style = CupertinoTheme.of(context).textTheme.textStyle;
          final fit =
              !large ||
              labels.values.every(
                (l) => textFitsOneLine(context, l, style, share),
              );
          final control = CupertinoSlidingSegmentedControl<AddMode>(
            groupValue: mode,
            onValueChanged: pick,
            proportionalWidth: !fit,
            children: children,
          );
          if (fit) return control;
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: control,
          );
        },
      );
    }
    // The popover's track and raised tab as drawn (E-R2-36); they keep the
    // label's contrast in dark too. The phones keep iOS's own.
    final c = DotTheme.of(context).colors;
    return CupertinoSlidingSegmentedControl<AddMode>(
      groupValue: mode,
      backgroundColor: c.chip,
      thumbColor: c.card,
      onValueChanged: pick,
      children: children,
    );
  }
}

/// Whether every label still fits its equal share of [width] beside
/// Material's 18 px check and 8 px gap, inside the 12 px side padding.
bool _checkFits(BuildContext context, Iterable<String> labels, double width) {
  if (!width.isFinite) return true;
  final style = Theme.of(context).textTheme.labelLarge;
  final scaler = MediaQuery.textScalerOf(context);
  final share = width / labels.length;
  const chrome = 18 + 8 + 2 * 12 + 2;
  for (final label in labels) {
    final painter = TextPainter(
      text: TextSpan(text: label, style: style),
      textDirection: Directionality.of(context),
      textScaler: scaler,
      maxLines: 1,
    )..layout();
    final wide = painter.width + chrome > share;
    painter.dispose();
    if (wide) return false;
  }
  return true;
}
