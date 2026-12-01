import 'package:flutter/widgets.dart';

/// Room kept at the day's foot for what floats over it there (Day ▾ on a
/// phone in portrait), so the reality insight sits above it (E-R2-23 §4)
/// while the thread itself scrolls as before.
class DayFootInset extends InheritedWidget {
  const DayFootInset({
    required this.extra,
    required super.child,
    this.lane = 0,
    this.laneAtEnd = false,
    super.key,
  });

  /// Logical pixels above the system's and the shell's insets.
  final double extra;

  /// How wide Day ▾ is, with its gap, so the empty day's buttons keep
  /// clear of it (ED-520); 0 where nothing floats.
  final double lane;

  /// Day ▾ floats at the end (the iPhone), else at the start.
  final bool laneAtEnd;

  /// [extra] where a [DayFootInset] is above [context]; else 0.
  static double of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<DayFootInset>()?.extra ?? 0;

  /// Day ▾'s lane where a [DayFootInset] is above [context].
  static ({double width, bool atEnd}) laneOf(BuildContext context) {
    final inset = context.dependOnInheritedWidgetOfExactType<DayFootInset>();
    return (width: inset?.lane ?? 0, atEnd: inset?.laneAtEnd ?? false);
  }

  @override
  bool updateShouldNotify(DayFootInset old) =>
      old.extra != extra || old.lane != lane || old.laneAtEnd != laneAtEnd;
}
