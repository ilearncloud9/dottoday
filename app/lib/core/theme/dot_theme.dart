import 'package:dottoday/core/theme/app_colours.dart';
import 'package:dottoday/core/theme/colour_math.dart';
import 'package:dottoday/core/theme/dot_colors.dart';
import 'package:dottoday/core/theme/dot_components.dart';
import 'package:dottoday/core/theme/dot_contrast.dart';
import 'package:dottoday/core/theme/dot_metrics.dart';
import 'package:dottoday/core/theme/dot_motion.dart';
import 'package:dottoday/core/theme/dot_type.dart';
import 'package:dottoday/core/theme/task_palette.dart';
import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

export 'account_decision_tokens.dart';
export 'account_delete_tokens.dart';
export 'account_tokens.dart';
export 'app_colours.dart';
export 'colour_math.dart';
export 'contrast.dart';
export 'dot_colors.dart';
export 'dot_contrast.dart';
export 'dot_dawn.dart';
export 'dot_glyphs.dart';
export 'dot_icon.dart';
export 'dot_idiom.dart';
export 'dot_metrics.dart';
export 'dot_motion.dart';
export 'dot_type.dart';
export 'look_metrics.dart';
export 'onboarding_tokens.dart';
export 'settings_android_tokens.dart';
export 'settings_tiles.dart';
export 'task_icons.dart';
export 'task_palette.dart';
export 'week_review_tokens.dart';

/// Concept A design tokens as a [ThemeExtension] (docs/10-ui-concept-a.md
/// §2, ADR-0007). The only theme: it lives in `app/lib/core/theme/`.
///
/// ```dart
/// final t = DotTheme.of(context);
/// Container(color: t.colors.card);
/// Text(title, style: t.styles.rowTitle);
/// AnimatedOpacity(duration: t.motion.base, ...);
/// ```
@immutable
final class DotTheme extends ThemeExtension<DotTheme> {
  const DotTheme({
    required this.colors,
    required this.styles,
    required this.tasks,
    this.motion = DotMotion.standard,
  });

  final DotColors colors;
  final DotType styles;

  /// The 9 task colours resolved for this brightness.
  final TaskPalette tasks;
  final DotMotion motion;

  /// Tokens for [context], with [motion] zeroed when the OS reduced-motion
  /// flag is on.
  static DotTheme of(BuildContext context) {
    final theme = Theme.of(context).extension<DotTheme>();
    assert(theme != null, 'DotTheme missing: use DotTheme.light()/dark().');
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final more = MediaQuery.maybeHighContrastOf(context) ?? false;
    final motion = DotMotion.resolve(reduceMotion: reduce);
    if (!more) return theme!.copyWith(motion: motion);
    // Increase Contrast (ED-248 C): every theme in the tree, sheets' and
    // popovers' own included, reads the stronger roles here.
    final c = theme!.colors.moreContrast();
    return theme.copyWith(
      motion: motion,
      colors: c,
      styles: DotContrast.styles(c),
    );
  }

  /// Light [ThemeData] with [accent] (Settings › Look).
  ///
  /// One instance per accent and platform: `MaterialApp` animates between unequal
  /// themes, so a fresh copy on every rebuild would re-run that animation.
  /// [platform] defaults to the running one; goldens pass theirs so the
  /// per-platform sheets and menus match the idiom they draw.
  static ThemeData light([
    DotAccent accent = DotAccent.fallback,
    TargetPlatform? platform,
  ]) => _themed(DotColors.light(accent), accent, platform);

  /// Dark [ThemeData] with [accent] (Settings › Look); cached like [light].
  static ThemeData dark([
    DotAccent accent = DotAccent.fallback,
    TargetPlatform? platform,
  ]) => _themed(DotColors.dark(accent), accent, platform);

  /// The app's [brightness] theme for its App colour: the custom colour
  /// when one is set ([accentHex], ED-221), else the named [accentKey].
  /// The mission's dawn sky asks for the dark one in either mode.
  static ThemeData forApp(
    Brightness brightness, {
    String? accentKey,
    String? accentHex,
    TargetPlatform? platform,
  }) {
    final picked = accentHex == null ? null : parseHex(accentHex);
    if (picked != null) {
      // A suggestion shows its dark partner in dark mode (ED-512).
      return DotTheme.custom(
        brightness,
        appColourIn(picked, brightness),
        platform,
      );
    }
    final accent = DotAccent.fromKey(accentKey);
    return brightness == Brightness.dark
        ? DotTheme.dark(accent, platform)
        : DotTheme.light(accent, platform);
  }

  /// [brightness]'s [ThemeData] around a custom App colour (Settings ›
  /// Appearance › Edit palette, ED-161); cached per colour like [light].
  static ThemeData custom(
    Brightness brightness,
    Color accent, [
    TargetPlatform? platform,
  ]) {
    final p = platform ?? defaultTargetPlatform;
    // Dragging Edit palette's sliders passes a colour per frame: keep the
    // few in use, not every one passed.
    if (_customCache.length > 8) _customCache.clear();
    return _customCache[(accent, brightness, p)] ??= _build(
      DotColors.custom(brightness, accent),
      p,
    );
  }

  static final _customCache =
      <(Color, Brightness, TargetPlatform), ThemeData>{};

  static ThemeData _themed(
    DotColors c,
    DotAccent accent,
    TargetPlatform? platform,
  ) {
    final p = platform ?? defaultTargetPlatform;
    return _cache[(accent, c.brightness, p)] ??= _build(c, p);
  }

  /// Keyed by platform too: ThemeData captures the target platform (and with
  /// it the §4 chrome idiom) when it is built.
  static final _cache = <(DotAccent, Brightness, TargetPlatform), ThemeData>{};

  @override
  DotTheme copyWith({
    DotColors? colors,
    DotType? styles,
    TaskPalette? tasks,
    DotMotion? motion,
  }) {
    return DotTheme(
      colors: colors ?? this.colors,
      styles: styles ?? this.styles,
      tasks: tasks ?? this.tasks,
      motion: motion ?? this.motion,
    );
  }

  @override
  DotTheme lerp(DotTheme? other, double t) {
    if (other == null) return this;
    return DotTheme(
      colors: colors.lerp(other.colors, t),
      styles: styles.lerp(other.styles, t),
      tasks: tasks.lerp(other.tasks, t),
      motion: t < 0.5 ? motion : other.motion,
    );
  }
}

ThemeData _build(DotColors c, TargetPlatform platform) {
  // Snackbars and tooltips sit on the inverse surface: the other mode's
  // raised surface and text, so their contrast is already tested.
  final inverse = c.isDark ? DotColors.light() : DotColors.dark();
  final type = DotType.withColors(text: c.ink, muted: c.secondary);
  final scheme = _scheme(c, inverse);
  final parts = DotComponents(c, type, platform);
  return ThemeData(
    useMaterial3: true,
    platform: platform,
    brightness: c.brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: c.ground,
    fontFamily: DotType.fontFamily,
    // Material shrinks controls on desktop (compact density, shrink-wrapped
    // targets), which took the Mac's and web's buttons to 40 px and below.
    // The 44 pt floor (03 §1, R-12) holds at every width and pointer; found
    // by the device a11y-tree check in M8.7 (08 §6.2).
    visualDensity: VisualDensity.standard,
    materialTapTargetSize: MaterialTapTargetSize.padded,
    // Android's predictive back previews the page underneath (07 Android,
    // M5.6); the other platforms keep their defaults.
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
      },
    ),
    textTheme: _textTheme(type),
    dividerColor: c.hairline,
    // Keyboard focus is visible everywhere (M3e.6, R-12): ink rows, cards
    // and chips take an accent wash; buttons also get a ring (below).
    focusColor: c.accent.withValues(alpha: _focusWash),
    iconButtonTheme: IconButtonThemeData(
      // Null at rest: each icon button keeps its own outline (or none).
      style: ButtonStyle(side: _focusRing(c)),
    ),
    // Pill buttons on every platform (`Main`, `A-android-today`).
    filledButtonTheme: FilledButtonThemeData(
      style: _pill(type, c, filled: true),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(style: _pill(type, c)),
    // Text buttons in the accent's ink, which keeps 4.5:1 on the page as
    // well as on cards (the raw accent is 4.3:1 on the page; M4.1, R-12).
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: c.accentText),
    ),
    // Sheets, dialogs, chips and menus (M18.4): from the theme, not the
    // caller, so an open sheet follows a light/dark switch (M3c.6).
    bottomSheetTheme: parts.sheet,
    dialogTheme: parts.dialog,
    chipTheme: parts.chip,
    menuTheme: MenuThemeData(style: parts.menu),
    popupMenuTheme: parts.popupMenu,
    inputDecorationTheme: parts.input,
    segmentedButtonTheme: parts.segmented,
    snackBarTheme: parts.snackBar,
    // Shown on a hover, not on a sweep (DotTouch.tooltipWait).
    tooltipTheme: const TooltipThemeData(waitDuration: DotTouch.tooltipWait),
    extensions: [
      DotTheme(colors: c, styles: type, tasks: TaskPalette.resolve(c)),
    ],
  );
}

TextTheme _textTheme(DotType t) => TextTheme(
  displaySmall: t.pageTitle,
  headlineSmall: t.topBarTitle,
  titleLarge: t.cardTitle,
  titleMedium: t.rowTitle,
  bodyLarge: t.body,
  bodyMedium: t.body,
  bodySmall: t.rowMeta,
  labelLarge: t.button,
  labelMedium: t.rowMeta,
  labelSmall: t.tabLabel,
);

ButtonStyle _pill(DotType type, DotColors c, {bool filled = false}) =>
    ButtonStyle(
      shape: const WidgetStatePropertyAll(StadiumBorder()),
      minimumSize: const WidgetStatePropertyAll(
        Size(DotTouch.android, DotTouch.android),
      ),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: DotSpace.l),
      ),
      textStyle: WidgetStatePropertyAll(type.button),
      // Disabled (E-G4-7-States D): the tile fill, ring-grey words.
      foregroundColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.disabled)
            ? c.ring
            : filled
            ? c.onAccent
            : c.ink,
      ),
      backgroundColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.disabled)
            ? c.tile
            : filled
            ? c.accentFill
            : c.card,
      ),
      side: _focusRing(
        c,
        rest: filled
            ? BorderSide.none
            : BorderSide(color: c.hairline, width: DotSpace.hairline),
      ),
    );

/// How strongly a focused ink row is washed with the accent.
const _focusWash = 0.22;

/// [rest] (null: the button's default), or a 2 px solid ring in the
/// accent while keyboard-focused (ED-211: 6.81:1 light).
WidgetStateProperty<BorderSide?> _focusRing(DotColors c, {BorderSide? rest}) =>
    WidgetStateProperty.resolveWith(
      (s) => s.contains(WidgetState.focused)
          ? BorderSide(color: c.accentText, width: DotSize.smallDotOutline)
          : rest,
    );

ColorScheme _scheme(DotColors c, DotColors inverse) => ColorScheme(
  brightness: c.brightness,
  primary: c.accent,
  onPrimary: c.onAccent,
  primaryContainer: Color.alphaBlend(c.tonal, c.card),
  onPrimaryContainer: c.accentText,
  secondary: c.accent,
  onSecondary: c.onAccent,
  // Concept A has no error hue (§2.1); errors are inline text (§5.4).
  error: c.ink,
  onError: c.card,
  surface: c.ground,
  onSurface: c.ink,
  onSurfaceVariant: c.secondary,
  surfaceContainerLowest: c.ground,
  surfaceContainerLow: c.card,
  surfaceContainer: c.card,
  surfaceContainerHigh: c.card,
  surfaceContainerHighest: c.card,
  outline: c.hairline,
  outlineVariant: c.hairline,
  inverseSurface: inverse.card,
  onInverseSurface: inverse.ink,
  inversePrimary: inverse.accentText,
);
