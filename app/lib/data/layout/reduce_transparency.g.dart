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
    r'1d05107956d4f334ee02052c862289d8c86cf872';
