import 'dart:ui' show ImageFilter;

import 'package:dottoday/core/editing/add_anchor.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/core/utils/text_fit.dart';
import 'package:dottoday/shared/dot/solid_chrome.dart';
import 'package:dottoday/shared/navigation/dot_shell.dart';
import 'package:dottoday/shared/navigation/drag_targets.dart';
import 'package:flutter/material.dart';

/// Android compact shell (ED-125, revised option C): a floating toolbar
/// 16 from the start, [barBottom] above the screen edge, with the + beside
/// it, both
/// frosted over the content on Android 12+ ([frosted]) and solid tonal
/// otherwise or with high contrast. The current place sits in a tonal
/// block with its name; Settings stays a tab until M18.7.
class MaterialBarShell extends StatelessWidget {
  const MaterialBarShell({
    required this.bar,
    required this.body,
    this.frosted = false,
    super.key,
  });

  final ShellBar bar;
  final Widget body;
  final bool frosted;

  /// How far the toolbar's bottom sits above the screen edge: 24 with
  /// gesture navigation (never inside the handle's inset), 16 above the
  /// system bar with 3-button navigation. Flutter doesn't report the mode;
  /// gesture navigation is the one with side back-gesture insets.
  static double barBottom(BuildContext context) {
    final inset = MediaQuery.paddingOf(context).bottom;
    final sides = MediaQuery.systemGestureInsetsOf(context);
    final buttons = inset > 0 && sides.left == 0 && sides.right == 0;
    if (buttons) return inset + DotSize.androidBarAboveButtons;
    return inset > DotSize.androidBarBottom ? inset : DotSize.androidBarBottom;
  }

  /// What content and toasts leave free above the safe area for the
  /// toolbar, plus [gap].
  static double clearance(BuildContext context, double gap) {
    final inset = MediaQuery.paddingOf(context).bottom;
    return barBottom(context) - inset + DotSize.androidBar + gap;
  }

  @override
  Widget build(BuildContext context) {
    // Box 173: the toolbar and + step aside while the keyboard is up, as
    // the mobile web bar does; riding above it they covered the field
    // being typed in (M21).
    final typing = MediaQuery.viewInsetsOf(context).bottom > 0;
    final onAdd = typing ? null : bar.onAdd;
    final bottom = barBottom(context);
    final glass = frosted && !solidChrome(context);
    return Scaffold(
      body: Stack(
        children: [
          // Content runs under the toolbar; its end clears it.
          ChromeClearance(bottom: clearance(context, DotSpace.l), child: body),
          if (bar.items.isNotEmpty && !typing)
            PositionedDirectional(
              start: DotSpace.l,
              end: onAdd == null
                  ? DotSpace.l
                  : DotSpace.l + DotSize.androidFab + DotSpace.s,
              bottom: bottom,
              height: DotSize.androidBar,
              child: _Toolbar(bar: bar, glass: glass),
            ),
          if (onAdd != null)
            PositionedDirectional(
              end: DotSpace.l,
              bottom: bottom + (DotSize.androidBar - DotSize.androidFab) / 2,
              child: AddDraggable(
                child: AddAnchor(
                  child: _Add(onAdd: onAdd, label: bar.addLabel, glass: glass),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// [child] on a [fill] that is frosted over the content when [glass]
/// (24 blur), else the solid colour.
class _Frost extends StatelessWidget {
  const _Frost({
    required this.fill,
    required this.alpha,
    required this.radius,
    required this.shadows,
    required this.glass,
    required this.child,
  });

  final Color fill;
  final double alpha;
  final double radius;
  final List<BoxShadow> shadows;
  final bool glass;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final shape = BorderRadius.circular(radius);
    final box = DecoratedBox(
      decoration: BoxDecoration(
        color: glass ? fill.withValues(alpha: alpha) : fill,
        borderRadius: shape,
        border: solidOutline(context),
      ),
      child: child,
    );
    return DecoratedBox(
      decoration: BoxDecoration(borderRadius: shape, boxShadow: shadows),
      child: ClipRRect(
        borderRadius: shape,
        child: glass
            ? BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: ChromeAlpha.blur / 2,
                  sigmaY: ChromeAlpha.blur / 2,
                ),
                child: box,
              )
            : box,
      ),
    );
  }
}

class _Toolbar extends StatelessWidget {
  const _Toolbar({required this.bar, required this.glass});

  final ShellBar bar;
  final bool glass;

  @override
  Widget build(BuildContext context) {
    final c = DotTheme.of(context).colors;
    return _Frost(
      fill: c.barAndroid,
      alpha: ChromeAlpha.bar,
      radius: DotSize.androidBar / 2,
      shadows: DotElevation.floating,
      glass: glass,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: DotSpace.xs,
          vertical: DotSpace.xs,
        ),
        child: LayoutBuilder(
          builder: (context, box) {
            final all = _allFit(context, box.maxWidth);
            final others = (bar.items.length - 1) * DotTouch.android;
            // Now and Settings select no tab (-1): then every place is
            // an icon at large text.
            final current =
                bar.selected >= 0 && bar.selected < bar.items.length;
            final own =
                all ||
                (current &&
                    _fits(context, bar.selected, box.maxWidth - others));
            return Row(
              children: [
                for (final (i, d) in bar.items.indexed)
                  if (all || i == bar.selected)
                    Expanded(child: _item(context, i, d, labelled: own))
                  else
                    SizedBox(
                      width: DotTouch.android,
                      child: _item(context, i, d, labelled: false),
                    ),
              ],
            );
          },
        ),
      ),
    );
  }

  /// Whether every name fits its share of the bar on one line. At large
  /// text they don't ("Calen", M21.2 B2): then only the current place shows
  /// its name, as Material's selected-label-only bar does, and the others
  /// are icons whose names are still spoken.
  bool _allFit(BuildContext context, double width) {
    final room = width / bar.items.length;
    return [
      for (var i = 0; i < bar.items.length; i++) i,
    ].every((i) => _fits(context, i, room));
  }

  /// Whether item [i]'s name fits [room] on one line; when even the
  /// current place's doesn't, it is an icon too, never a cut word.
  bool _fits(BuildContext context, int i, double room) {
    final t = DotTheme.of(context);
    final style = t.styles.androidTab(
      i == bar.selected ? t.styles.tabLabelActive : t.styles.tabLabel,
    );
    return textFitsOneLine(
      context,
      bar.items[i].label,
      style,
      room - 2 * DotSpace.xxs,
    );
  }

  Widget _item(
    BuildContext context,
    int i,
    ShellDestination d, {
    required bool labelled,
  }) {
    final t = DotTheme.of(context);
    final c = t.colors;
    final selected = i == bar.selected;
    final ink = selected ? c.onTonalAndroid : c.ink2;
    return Semantics(
      button: true,
      selected: selected,
      label: d.semanticLabel,
      excludeSemantics: true,
      onTap: () => bar.onSelect(i),
      child: Material(
        color: selected ? c.tonalAndroid : Colors.transparent,
        borderRadius: BorderRadius.circular(DotRadii.tile),
        child: InkWell(
          onTap: () => bar.onSelect(i),
          borderRadius: BorderRadius.circular(DotRadii.tile),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: DotSpace.xxs,
            children: [
              ShellIcon(destination: d, active: selected, color: ink),
              if (labelled)
                Text(
                  d.label,
                  maxLines: 1,
                  softWrap: false,
                  style: t.styles
                      .androidTab(
                        selected ? t.styles.tabLabelActive : t.styles.tabLabel,
                      )
                      .copyWith(color: ink),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The + (ED-125, ED-240): 56, radius 16, frosted tonal, named "Add a
/// task".
class _Add extends StatelessWidget {
  const _Add({required this.onAdd, required this.label, required this.glass});

  final VoidCallback onAdd;
  final String label;
  final bool glass;

  @override
  Widget build(BuildContext context) {
    final c = DotTheme.of(context).colors;
    return _Frost(
      fill: c.fabAndroid,
      alpha: ChromeAlpha.fab,
      radius: DotRadii.fabAndroid,
      shadows: DotElevation.floating,
      glass: glass,
      child: SizedBox.square(
        dimension: DotSize.androidFab,
        child: IconButton(
          onPressed: onAdd,
          tooltip: label,
          icon: DotIcon(DotGlyphs.add, color: c.onTonalAndroid, active: true),
        ),
      ),
    );
  }
}
