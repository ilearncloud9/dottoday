import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_draft_stash.g.dart';

/// The title typed into an Add that was dragged away (owner, M21 fix
/// round): the next Add opens with it, so nothing typed is lost. A plain
/// holder, not state anything watches: it is written while the sheet
/// unmounts, when providers may not notify. In memory only; never stored,
/// synced or logged (titles are PII, CLAUDE.md §4).
final class AddDraftStash {
  String? _text;

  /// Keeps [text] for the next Add.
  void keep(String text) => _text = text;

  /// The kept text, once; null when there is none.
  String? take() {
    final text = _text;
    _text = null;
    return text;
  }
}

/// The app's one [AddDraftStash].
@Riverpod(keepAlive: true)
AddDraftStash addDraftStash(Ref ref) => AddDraftStash();
