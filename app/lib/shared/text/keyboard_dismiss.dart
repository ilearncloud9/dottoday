import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

/// How the on-screen keyboard goes away, for the whole app (owner,
/// ED-523). Above every route, so every text field and scroll view takes
/// it, sheets and dialogs included.
///
/// - A tap anywhere outside the focused field closes the keyboard. Flutter
///   does this only on the web and with a mouse; on iPhone and Android a
///   touch outside left it open until the tap happened to land on
///   something that took focus. Taps on the field and its own buttons
///   (clear, suffix icons: its `TextFieldTapRegion`) keep it.
/// - Dragging any scroll view closes it, as lists do on iOS and Android.
///   A field scrolling its own text, and the page scrolling the field into
///   view, do not.
/// - Return: one-line fields close it as before; multi-line fields add a
///   line, and a tap outside closes them.
class KeyboardDismiss extends StatelessWidget {
  const KeyboardDismiss({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Actions(
    actions: {EditableTextTapOutsideIntent: _TapOutside()},
    child: ScrollConfiguration(
      behavior: ScrollConfiguration.of(context).copyWith(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      ),
      child: child,
    ),
  );
}

/// Unfocuses the field a pointer went down outside of, for every pointer
/// but a trackpad's (its gestures are scrolls and pinches, not taps).
class _TapOutside extends ContextAction<EditableTextTapOutsideIntent> {
  @override
  void invoke(EditableTextTapOutsideIntent intent, [BuildContext? context]) {
    if (intent.pointerDownEvent.kind == PointerDeviceKind.trackpad) return;
    intent.focusNode.unfocus();
  }
}
