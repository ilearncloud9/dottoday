// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'native_sheet_glass.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether iOS's own glass can sit behind a pull-up sheet (ED-513): the
/// app registers `dottoday/sheet_glass` (ios/Runner/SheetGlass.swift).
/// Tests, the web and Android answer false and keep Flutter's own blur
/// or Android's solid sheet.

@ProviderFor(nativeSheetGlass)
final nativeSheetGlassProvider = NativeSheetGlassProvider._();

/// Whether iOS's own glass can sit behind a pull-up sheet (ED-513): the
/// app registers `dottoday/sheet_glass` (ios/Runner/SheetGlass.swift).
/// Tests, the web and Android answer false and keep Flutter's own blur
/// or Android's solid sheet.

final class NativeSheetGlassProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  /// Whether iOS's own glass can sit behind a pull-up sheet (ED-513): the
  /// app registers `dottoday/sheet_glass` (ios/Runner/SheetGlass.swift).
  /// Tests, the web and Android answer false and keep Flutter's own blur
  /// or Android's solid sheet.
  NativeSheetGlassProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nativeSheetGlassProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nativeSheetGlassHash();

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    return nativeSheetGlass(ref);
  }
}

String _$nativeSheetGlassHash() => r'2da776320dbef035cf6bbce87764120bd11c5b35';
