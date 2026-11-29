import 'package:dottoday/core/theme/dot_idiom.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// On the Mac, a Control-click is the secondary click (Apple HIG,
/// pointing devices): while Control is held, a click on [child] runs
/// [onMenu] (its right-click menu) instead of the child's own tap (M21:
/// it opened the editor). Elsewhere, and with no menu, [child] as it is.
class ControlClick extends StatefulWidget {
  const ControlClick({required this.onMenu, required this.child, super.key});

  /// What a right-click on [child] does; null when it has no menu.
  final GestureTapUpCallback? onMenu;
  final Widget child;

  @override
  State<ControlClick> createState() => _ControlClickState();
}

class _ControlClickState extends State<ControlClick> {
  bool _control = HardwareKeyboard.instance.isControlPressed;

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onKey);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    super.dispose();
  }

  // Never handles the key: it only watches Control.
  bool _onKey(KeyEvent _) {
    final control = HardwareKeyboard.instance.isControlPressed;
    if (control != _control && mounted) setState(() => _control = control);
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final onMenu = widget.onMenu;
    if (onMenu == null || !macApp(context)) return widget.child;
    return Stack(
      children: [
        widget.child,
        if (_control)
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              excludeFromSemantics: true,
              onTapUp: onMenu,
            ),
          ),
      ],
    );
  }
}
