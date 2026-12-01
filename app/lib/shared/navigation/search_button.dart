import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/router/app_routes.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Search on phones (ED-518): Settings took its tab, so it opens from
/// Today's top row, beside Sync. 44 pt / 48 dp, named for screen readers.
class SearchButton extends StatelessWidget {
  const SearchButton({super.key});

  @override
  Widget build(BuildContext context) {
    final c = DotTheme.of(context).colors;
    final label = context.l10n.navSearch;
    // As Sync beside it: its glyph size and colour, a 48 target.
    final material = DotIdiom.of(context) == DotIdiom.material;
    const size = DotTouch.android;
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: Tooltip(
        message: label,
        child: InkResponse(
          radius: size / 2,
          onTap: () => context.go(AppRoutes.search),
          child: SizedBox.square(
            dimension: size,
            child: Center(
              child: DotIcon(
                DotGlyphs.search,
                color: material ? c.ink2 : c.secondary,
                size: material
                    ? DotSize.headerGlyphAndroid
                    : DotSize.headerGlyph,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
