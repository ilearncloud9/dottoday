import 'dart:ui' show ImageFilter;

import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/data/layout/native_sheet_glass.dart';
import 'package:dottoday/shared/dot/solid_chrome.dart';
import 'package:dottoday/shared/sheets/sheet_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A pull-up sheet's floating glass (ED-513, Structured's sheet): in from
/// the screen's sides and bottom, rounded all round, the screen behind it
/// showing through.
///
/// The glass is the platform's own where it has one: iOS's (Liquid Glass
/// on 26+, the thick material before) through `dottoday/sheet_glass`.
/// Elsewhere (the web, tests) Flutter blurs. Over either, the theme's
/// [DotColors.sheetGlass] tint keeps grey text at 4.5:1. With Reduce
/// Transparency or Increase Contrast the sheet is solid with an outline.
class SheetGlass extends StatelessWidget {
  const SheetGlass({required this.child, this.handle = true, super.key});

  final Widget child;

  /// Draws the grabber, which also closes the sheet for a screen reader.
  final bool handle;

  static const _shape = BorderRadius.all(
    Radius.circular(DotRadii.floatingSheet),
  );

  @override
  Widget build(BuildContext context) {
    final c = DotTheme.of(context).colors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final solid = solidChrome(context);
    final native = !solid && sheetFlag(context, nativeSheetGlassProvider);
    final body = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: _shape,
        color: solid ? c.sheet : c.sheetGlass,
        border:
            solidOutline(context) ?? Border.all(color: c.glassEdge, width: 0.5),
      ),
      child: ClipRRect(
        borderRadius: _shape,
        // The tint is a box, not Material: rows' ink lands here, over it.
        child: Material(
          type: MaterialType.transparency,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (handle) const _Grabber(),
              Flexible(child: child),
            ],
          ),
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        DotRadii.floatingSheetInset,
        0,
        DotRadii.floatingSheetInset,
        DotRadii.floatingSheetInset,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: _shape,
          boxShadow: solid ? null : DotElevation.floatingSheet(c, dark: dark),
        ),
        child: switch ((solid, native)) {
          (true, _) => body,
          (false, true) => Stack(
            children: [
              Positioned.fill(child: _NativeGlass(dark: dark)),
              body,
            ],
          ),
          (false, false) => ClipRRect(
            borderRadius: _shape,
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: ChromeAlpha.sheetBlur / 2,
                sigmaY: ChromeAlpha.sheetBlur / 2,
              ),
              child: body,
            ),
          ),
        },
      ),
    );
  }
}

/// iOS's glass behind the sheet. Not clipped by Flutter (a mask stops the
/// effect sampling what is behind it): the native view rounds itself. It
/// takes no touches, so the sheet's drag and taps stay Flutter's.
class _NativeGlass extends StatelessWidget {
  const _NativeGlass({required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: UiKitView(
      // A new view when the theme flips: its appearance is set at birth.
      key: ValueKey(dark),
      viewType: 'dottoday/sheet_glass', // l10n-ignore: platform view id
      creationParams: {
        'radius': DotRadii.floatingSheet, // l10n-ignore: native argument
        'dark': dark, // l10n-ignore: native argument
      },
      creationParamsCodec: const StandardMessageCodec(),
    ),
  );
}

/// The grabber, as iOS draws it: 36 × 5 in [DotColors.grabber]. Its
/// 48-tall row closes the sheet for a screen reader, as Material's handle
/// does (and at Material's size, which the tap-target checks hold it to).
class _Grabber extends StatelessWidget {
  const _Grabber();

  @override
  Widget build(BuildContext context) {
    final c = DotTheme.of(context).colors;
    final l = MaterialLocalizations.of(context);
    return Semantics(
      container: true,
      button: true,
      label: l.modalBarrierDismissLabel,
      onTap: () => Navigator.of(context).maybePop(),
      child: SizedBox(
        height: DotTouch.android,
        child: Align(
          alignment: const Alignment(0, -0.4),
          child: Container(
            width: DotSize.grabber.width,
            height: DotSize.grabber.height,
            decoration: BoxDecoration(
              color: c.grabber,
              borderRadius: BorderRadius.circular(DotSize.grabber.height / 2),
            ),
          ),
        ),
      ),
    );
  }
}
