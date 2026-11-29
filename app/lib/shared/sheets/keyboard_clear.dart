import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Ends [child] where the on-screen keyboard begins, by only the part of
/// it the keyboard covers, so a focused step or note scrolls into view
/// above the keyboard (handoff box 211). A sheet that runs under the
/// keyboard (iPhone's card sheet) shrinks by the overlap; a popover that
/// already sits above it keeps its size.
class KeyboardClear extends StatefulWidget {
  const KeyboardClear({required this.child, super.key});

  final Widget child;

  @override
  State<KeyboardClear> createState() => _KeyboardClearState();
}

class _KeyboardClearState extends State<KeyboardClear> {
  final _box = GlobalKey();
  double _overlap = 0;

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.viewInsetsOf(context).bottom;
    final screen = MediaQuery.sizeOf(context).height;
    // Measured after layout: how far this box's bottom (its padding
    // included) runs past the keyboard's top.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final render = _box.currentContext?.findRenderObject();
      if (render is! RenderBox || !render.hasSize) return;
      final bottom = render.localToGlobal(Offset(0, render.size.height)).dy;
      final overlap = math.max(0, bottom - (screen - inset)).toDouble();
      if ((overlap - _overlap).abs() > 0.5) setState(() => _overlap = overlap);
    });
    return Padding(
      key: _box,
      padding: EdgeInsets.only(bottom: inset == 0 ? 0 : _overlap),
      child: widget.child,
    );
  }
}
