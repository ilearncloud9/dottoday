import 'package:dottoday/core/layout/app_layout.dart';
import 'package:flutter/widgets.dart';

/// [header] over [body], where [header] slides up out of view as [body]
/// scrolls down and comes back as soon as it scrolls up, like a large
/// title. Only above [AppLayout.largeText]: at 200 % Today's date, week
/// strip and cards otherwise leave the day a fifth of the screen (M21.2
/// F1). The day scrolls in its own view, so a [NestedScrollView] can't
/// drive this; the body's scroll notifications do.
class ScrollAwayHeader extends StatefulWidget {
  const ScrollAwayHeader({required this.header, required this.body, super.key});

  final Widget header;
  final Widget body;

  @override
  State<ScrollAwayHeader> createState() => _ScrollAwayHeaderState();
}

class _ScrollAwayHeaderState extends State<ScrollAwayHeader> {
  final _key = GlobalKey();

  /// How much of the header is out of view, in pixels.
  double _hidden = 0;

  /// The share of the header still in view.
  double _shown = 1;

  bool get _active =>
      MediaQuery.textScalerOf(context).scale(1) > AppLayout.largeText;

  /// A scroll the person started (a drag and its fling). The day's own
  /// jump to now when it opens leaves the header in view.
  bool _byHand = false;

  bool _onScroll(ScrollNotification n) {
    // The day's own vertical scroll only; the pager's swipe is horizontal.
    if (n.metrics.axis != Axis.vertical) return false;
    switch (n) {
      case ScrollStartNotification(:final dragDetails):
        _byHand = dragDetails != null;
      case ScrollEndNotification():
        _byHand = false;
      case ScrollUpdateNotification(:final scrollDelta?) when _byHand:
        _follow(n, scrollDelta, finger: n.dragDetails != null);
      // Android's clamped end: pulling on past it hides more.
      case OverscrollNotification(:final overscroll) when _byHand:
        if (overscroll > 0) _follow(n, overscroll, finger: true);
      default:
        break;
    }
    return false;
  }

  /// Moves the header by [delta]. A short day ends before the header is
  /// gone: pulling past its end keeps hiding it, and the bounce back from
  /// there never brings it back; only a finger pulling down, a fling up
  /// through the day, or reaching its top does.
  void _follow(ScrollNotification n, double delta, {required bool finger}) {
    if (!_active) return;
    final m = n.metrics;
    if (delta < 0 && !finger && m.pixels >= m.maxScrollExtent - 1) return;
    if (delta < 0 && m.pixels > m.maxScrollExtent) return;
    final height = _key.currentContext?.size?.height ?? 0;
    // Scrolled up to the day's top, the header is whole again.
    final next = delta < 0 && m.pixels <= m.minScrollExtent
        ? 0.0
        : (_hidden + delta).clamp(0.0, height);
    if (next == _hidden) return;
    setState(() {
      _hidden = next;
      _shown = height == 0 ? 1 : (height - next) / height;
    });
  }

  @override
  Widget build(BuildContext context) {
    final header = KeyedSubtree(key: _key, child: widget.header);
    // Back to whole when the text gets smaller again.
    final shown = _active ? _shown : 1.0;
    return NotificationListener<ScrollNotification>(
      onNotification: _onScroll,
      child: Column(
        children: [
          // Laid out whole but drawn shifted up by what is hidden.
          ClipRect(
            child: Align(
              alignment: Alignment.bottomCenter,
              heightFactor: shown,
              child: header,
            ),
          ),
          Expanded(child: widget.body),
        ],
      ),
    );
  }
}
