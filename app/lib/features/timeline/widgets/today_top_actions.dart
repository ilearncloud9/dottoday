import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/shared/navigation/glass_capsule.dart';
import 'package:flutter/material.dart';

/// "‹ Today" (ED-034, `A-ios-future-month`): one tap back to the current
/// date from any other day, before the title. Its own glass capsule on
/// iPhone; a tonal pill on Android.
class TodayBack extends StatelessWidget {
  const TodayBack({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = DotTheme.of(context);
    final c = t.colors;
    final glass = DotIdiom.of(context) == DotIdiom.cupertino;
    final label = context.l10n.todayPill;
    final content = Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        DotSpace.s,
        0,
        DotSpace.m,
        0,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: DotSpace.xxs,
        children: [
          DotIcon(
            DotGlyphs.chevronLeft,
            color: glass ? c.accentText : c.onTonalAndroid,
            size: DotSize.rowIcon,
            bold: true,
          ),
          Text(
            label,
            style: t.styles.button.copyWith(
              color: glass ? c.accentText : c.onTonalAndroid,
            ),
          ),
        ],
      ),
    );
    final button = Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: glass ? DotTouch.min : DotTouch.android,
          ),
          child: Center(widthFactor: 1, child: content),
        ),
      ),
    );
    if (glass) return GlassCapsule(child: button);
    return Material(
      color: c.tonalAndroid,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: button,
    );
  }
}
