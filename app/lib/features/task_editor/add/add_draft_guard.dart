import 'dart:async';

import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/features/task_editor/add/state/add_draft_stash.dart';
import 'package:dottoday/features/task_editor/add/state/add_flow.dart';
import 'package:dottoday/shared/sheets/dot_alert.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Typed text in Add is never thrown away silently (owner, M21 fix round;
/// R-08): closing Add with a title typed (Cancel, ✕, Back, Esc, a tap
/// outside) asks "Discard this task?" in the platform's own alert, an
/// action sheet on iPhone. A sheet dragged away closes without asking
/// (Flutter's sheets pop on a drag), so its text is kept for the next Add
/// instead. A save, Accept, More or a hand-off to Brain dump calls
/// [leave] first: no question, nothing kept.
class AddDraftGuard extends ConsumerStatefulWidget {
  const AddDraftGuard({required this.request, required this.child, super.key});

  final AddRequest request;
  final Widget child;

  /// The close that follows hands the text on (saved, accepted, More,
  /// Brain dump): it neither asks nor keeps anything.
  static void leave(BuildContext context) =>
      context.findAncestorStateOfType<_AddDraftGuardState>()?._leaving = true;

  @override
  ConsumerState<AddDraftGuard> createState() => _AddDraftGuardState();
}

class _AddDraftGuardState extends ConsumerState<AddDraftGuard> {
  bool _leaving = false;
  String _text = '';
  // Read now: dispose may not use ref (Riverpod 3).
  late final AddDraftStash _stash;

  @override
  void initState() {
    super.initState();
    _stash = ref.read(addDraftStashProvider);
  }

  bool get _typed => _text.trim().isNotEmpty;

  @override
  void dispose() {
    if (_typed && !_leaving) _stash.keep(_text);
    super.dispose();
  }

  void _onPop(bool didPop, Object? _) {
    if (didPop) return;
    // [AddDraftGuard.leave] came in the same frame as the close.
    if (_leaving) return Navigator.of(context).pop();
    unawaited(_ask());
  }

  Future<void> _ask() async {
    final l10n = context.l10n;
    final discard = await showChoiceAlert<bool>(
      context,
      sheet: true,
      title: l10n.addDiscardTitle,
      message: l10n.addDiscardBody,
      choices: [
        AlertChoice(label: l10n.addDiscard, value: true),
        AlertChoice(
          label: l10n.addKeepEditing,
          value: false,
          cancel: true,
          primary: true,
        ),
      ],
    );
    if (discard != true || !mounted) return;
    _leaving = true;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    _text = ref.watch(
      addFlowProvider(widget.request).select((s) => s.value?.text ?? ''),
    );
    return PopScope(
      canPop: !_typed || _leaving,
      onPopInvokedWithResult: _onPop,
      child: widget.child,
    );
  }
}
