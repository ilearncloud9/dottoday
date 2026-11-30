import 'dart:ui' show ImageFilter;

import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/data/layout/frosted_chrome.dart';
import 'package:dottoday/shared/sheets/sheet_flags.dart';
import 'package:dottoday/shared/sheets/sheet_glass.dart';
import 'package:flutter/material.dart';

/// Every pull-up sheet on a phone (ED-513), at its half or full detent.
///
/// On iPhone, a narrow iPad and the web, a [SheetGlass]: the sheet floats
/// in from the screen's edges on the platform's glass, like Structured's.
/// On Android, the Material sheet stays solid ([shape] for its top
/// corners) and the screen behind it blurs on Android 12+.
///
/// [handle] draws the grabber; [useSafeArea] keeps the sheet under the
/// status bar.
///
/// ```dart
/// showPullUpSheet<void>(
///   context: context,
///   builder: (_) => const MySheetBody(),
/// );
/// ```
Future<T?> showPullUpSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  RouteSettings? routeSettings,
  bool useSafeArea = false,
  bool handle = true,
  ShapeBorder? shape,
}) {
  final navigator = Navigator.of(context, rootNavigator: true);
  final l = MaterialLocalizations.of(context);
  final android = androidApp(context) && !webChrome(context);
  final frosted = android && sheetFlag(context, frostedChromeProvider);
  return navigator.push(
    _PullUpRoute<T>(
      frosted: frosted,
      builder: android
          ? builder
          : (sheet) => SheetGlass(
              handle: handle,
              child: Builder(builder: builder),
            ),
      capturedThemes: InheritedTheme.capture(
        from: context,
        to: navigator.context,
      ),
      isScrollControlled: true,
      barrierLabel: l.scrimLabel,
      barrierOnTapHint: l.scrimOnTapHint(l.bottomSheetLabel),
      backgroundColor: android ? null : Colors.transparent,
      elevation: android ? null : 0,
      shape: android ? shape : null,
      modalBarrierColor: Theme.of(context).bottomSheetTheme.modalBarrierColor,
      showDragHandle: android && handle,
      settings: routeSettings,
      useSafeArea: useSafeArea,
    ),
  );
}

/// Material's sheet route, with the screen behind blurred on Android 12+
/// ([frosted], ED-513) as the scrim fades in.
class _PullUpRoute<T> extends ModalBottomSheetRoute<T> {
  _PullUpRoute({
    required this.frosted,
    required super.builder,
    required super.isScrollControlled,
    super.capturedThemes,
    super.barrierLabel,
    super.barrierOnTapHint,
    super.backgroundColor,
    super.elevation,
    super.shape,
    super.modalBarrierColor,
    super.showDragHandle,
    super.settings,
    super.useSafeArea,
  });

  final bool frosted;

  @override
  Widget buildModalBarrier() {
    final barrier = super.buildModalBarrier();
    final animation = this.animation;
    if (!frosted || animation == null) return barrier;
    return AnimatedBuilder(
      animation: animation,
      builder: (_, child) {
        final sigma = ChromeAlpha.sheetBehindBlur * animation.value;
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
          child: child,
        );
      },
      child: barrier,
    );
  }
}
