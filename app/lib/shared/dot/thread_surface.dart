import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:flutter/widgets.dart';

/// Marks a subtree drawn on a surface lighter than the ground (the Mac and
/// web Workspace's canvas, cards) so the dotted thread in it takes the
/// lighter dark shade (ED-179; ED-512: #6C6C70, 3.25:1 on #1C1C1E, where the
/// ground's #6B6369 is 2.65:1). Light mode and Increase Contrast use one
/// thread colour everywhere, so nothing changes there.
class RaisedSurface extends InheritedWidget {
  const RaisedSurface({required super.child, super.key});

  /// Whether [context] is inside a [RaisedSurface].
  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<RaisedSurface>() != null;

  @override
  bool updateShouldNotify(RaisedSurface oldWidget) => false;
}

/// The dotted thread's colour where [context] sits (ED-179).
Color threadColor(BuildContext context) {
  final c = DotTheme.of(context).colors;
  return RaisedSurface.of(context) ? c.threadOnRaised : c.threadAhead;
}
