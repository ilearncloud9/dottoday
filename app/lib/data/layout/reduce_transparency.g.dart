// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reduce_transparency.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether floating glass should be solid (ED-248 C), which Flutter does
/// not report: Reduce Transparency, asked of iOS and macOS
/// (`ReduceTransparencyBridge.swift`) and of the browser; on Android, which
/// has no such setting, high-contrast text (`HighContrastBridge.kt`; box
/// 172). False in tests and when the native side is missing.

@ProviderFor(reduceTransparency)
final reduceTransparencyProvider = ReduceTransparencyProvider._();

/// Whether floating glass should be solid (ED-248 C), which Flutter does
/// not report: Reduce Transparency, asked of iOS and macOS
/// (`ReduceTransparencyBridge.swift`) and of the browser; on Android, which
/// has no such setting, high-contrast text (`HighContrastBridge.kt`; box
/// 172). False in tests and when the native side is missing.

final class ReduceTransparencyProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, Stream<bool>>
    with $FutureModifier<bool>, $StreamProvider<bool> {
  /// Whether floating glass should be solid (ED-248 C), which Flutter does
  /// not report: Reduce Transparency, asked of iOS and macOS
  /// (`ReduceTransparencyBridge.swift`) and of the browser; on Android, which
  /// has no such setting, high-contrast text (`HighContrastBridge.kt`; box
  /// 172). False in tests and when the native side is missing.
  ReduceTransparencyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reduceTransparencyProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reduceTransparencyHash();

  @$internal
  @override
  $StreamProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<bool> create(Ref ref) {
    return reduceTransparency(ref);
  }
}

String _$reduceTransparencyHash() =>
    r'a0d94fb7e1a7c86c1de7a1cfbae1950814bd63f3';

/// The Mac's Increase Contrast (QA box 186, ED-536), which Flutter reports
/// on iOS but not on macOS: the app root sets `MediaQuery.highContrast`
/// from it, so `DotTheme` reads the stronger roles (ED-248 C) as on the
/// iPhone. False elsewhere, in tests and without the native side.

@ProviderFor(macIncreaseContrast)
final macIncreaseContrastProvider = MacIncreaseContrastProvider._();

/// The Mac's Increase Contrast (QA box 186, ED-536), which Flutter reports
/// on iOS but not on macOS: the app root sets `MediaQuery.highContrast`
/// from it, so `DotTheme` reads the stronger roles (ED-248 C) as on the
/// iPhone. False elsewhere, in tests and without the native side.

final class MacIncreaseContrastProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, Stream<bool>>
    with $FutureModifier<bool>, $StreamProvider<bool> {
  /// The Mac's Increase Contrast (QA box 186, ED-536), which Flutter reports
  /// on iOS but not on macOS: the app root sets `MediaQuery.highContrast`
  /// from it, so `DotTheme` reads the stronger roles (ED-248 C) as on the
  /// iPhone. False elsewhere, in tests and without the native side.
  MacIncreaseContrastProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'macIncreaseContrastProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$macIncreaseContrastHash();

  @$internal
  @override
  $StreamProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<bool> create(Ref ref) {
    return macIncreaseContrast(ref);
  }
}

String _$macIncreaseContrastHash() =>
    r'60729e0448c8e2a5eb2281a478f8fddcd8814e76';
