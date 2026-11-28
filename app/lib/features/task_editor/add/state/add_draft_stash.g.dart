// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_draft_stash.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The app's one [AddDraftStash].

@ProviderFor(addDraftStash)
final addDraftStashProvider = AddDraftStashProvider._();

/// The app's one [AddDraftStash].

final class AddDraftStashProvider
    extends $FunctionalProvider<AddDraftStash, AddDraftStash, AddDraftStash>
    with $Provider<AddDraftStash> {
  /// The app's one [AddDraftStash].
  AddDraftStashProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'addDraftStashProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$addDraftStashHash();

  @$internal
  @override
  $ProviderElement<AddDraftStash> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AddDraftStash create(Ref ref) {
    return addDraftStash(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AddDraftStash value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AddDraftStash>(value),
    );
  }
}

String _$addDraftStashHash() => r'b431540655e9808ae410d0140cff128996cf2760';
