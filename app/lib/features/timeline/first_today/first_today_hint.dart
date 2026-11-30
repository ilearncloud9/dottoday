import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/features/timeline/first_today/first_today_rise.dart';
import 'package:dottoday/features/timeline/widgets/today_compact.dart';
import 'package:flutter/material.dart';

/// "Tap the circle when it's done" (the prototype's `.hint`, ED-490): a
/// dark pill just under the hinted task's done circle ([link]), its arrow
/// pointing up at the circle and the pill ending 20 past it, so the row's
/// words stay clear (the circle is at the row's end, where the prototype's
/// dot was at its start); it rises in at 1.1 s, is announced once, and
/// once [gone] leaves 6 up over 400 ms. Drawn in the overlay, above the
/// rows; it takes no taps.
class FirstTodayHint extends StatefulWidget {
  const FirstTodayHint({
    required this.link,
    required this.gone,
    required this.child,
    super.key,
  });

  final LayerLink link;
  final bool gone;

  /// What the hint floats over (the day).
  final Widget child;

  @override
  State<FirstTodayHint> createState() => _FirstTodayHintState();
}

/// A leaf: the overlay's controller and which side of the circle the
/// pill is on.
class _FirstTodayHintState extends State<FirstTodayHint> {
  final _portal = OverlayPortalController()..show();
  final _pillKey = GlobalKey();

  /// Over the circle instead of under it: a task near the screen's foot
  /// put the pill under Day ▾ and the tab bar, which the app can't draw
  /// over (M21.3, on a real iPhone).
  bool _above = false;

  /// After layout: flips the pill above the circle when, under it, it
  /// would reach the strip Day ▾ and the tab bar keep (ED-505 A). It is
  /// still hidden then (it rises at 1.1 s), so the flip is never seen.
  void _place() {
    if (!mounted || _above) return;
    final box = _pillKey.currentContext?.findRenderObject();
    if (box is RenderBox && box.hasSize && box.attached) {
      final bottom = box.localToGlobal(Offset(0, box.size.height)).dy;
      final limit = MediaQuery.sizeOf(context).height - dayChipFloat(context);
      if (bottom > limit) return setState(() => _above = true);
    }
    // The follower joins its circle a frame or two after it is first laid
    // out, so look again over the first second.
    if (_checks++ < _maxChecks) {
      WidgetsBinding.instance
        ..addPostFrameCallback((_) => _place())
        ..scheduleFrame();
    }
  }

  int _checks = 0;
  static const _maxChecks = 60;

  @override
  Widget build(BuildContext context) => OverlayPortal(
    controller: _portal,
    overlayChildBuilder: (_) => _pill(context),
    child: widget.child,
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _place());
  }

  Widget _pill(BuildContext context) {
    final t = DotTheme.of(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Positioned(
      left: 0,
      top: 0,
      child: CompositedTransformFollower(
        link: widget.link,
        showWhenUnlinked: false,
        // Under the circle (28 in a 44 target), the arrow's tip 6 below
        // its ring and under its centre, the pill's corner past it.
        targetAnchor: _above ? Alignment.topCenter : Alignment.bottomCenter,
        followerAnchor: switch ((_above, rtl)) {
          (false, false) => Alignment.topRight,
          (false, true) => Alignment.topLeft,
          (true, false) => Alignment.bottomRight,
          (true, true) => Alignment.bottomLeft,
        },
        offset: Offset(
          (rtl ? -1 : 1) * (OnbSize.hint / 2),
          (_above ? -1 : 1) *
              (OnbSize.hintGap - (DotTouch.android - DotSize.doneCircle) / 2),
        ),
        child: IgnorePointer(
          child: AnimatedOpacity(
            opacity: widget.gone ? 0 : 1,
            duration: OnbMotion.hintLeave,
            child: AnimatedSlide(
              offset: widget.gone
                  ? const Offset(0, -OnbSize.hintLeave / OnbSize.hint)
                  : Offset.zero,
              duration: OnbMotion.hintLeave,
              child: FirstTodayRise(
                delay: OnbMotion.hintStart,
                child: Semantics(
                  liveRegion: true,
                  child: _Pill(
                    key: _pillKey,
                    text: context.l10n.firstTodayHint,
                    colors: t.colors,
                    style: t.styles.onbHint,
                    above: _above,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The pill and its arrow, in the toast colours.
class _Pill extends StatelessWidget {
  const _Pill({
    required this.text,
    required this.colors,
    required this.style,
    this.above = false,
    super.key,
  });

  final String text;
  final DotColors colors;
  final TextStyle style;

  /// Over the circle: the arrow under the pill, pointing down.
  final bool above;

  @override
  Widget build(BuildContext context) {
    // The arrow at the circle's centre: half a pill's height in.
    final arrow = Padding(
      padding: const EdgeInsetsDirectional.only(
        end: OnbSize.hint / 2 - OnbSize.hintArrow,
      ),
      child: CustomPaint(
        size: const Size(OnbSize.hintArrow * 2, OnbSize.hintArrow),
        painter: _Arrow(colors.toast, down: above),
      ),
    );
    final pill = Container(
      constraints: const BoxConstraints(minHeight: OnbSize.hint),
      padding: const EdgeInsets.symmetric(
        horizontal: OnbSize.hintPad,
        vertical: DotSpace.xs,
      ),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.toast,
        borderRadius: BorderRadius.circular(OnbSize.hint / 2),
      ),
      // Never wider than the page: at large text the words wrap rather
      // than run off the screen's edge (M21.3).
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth:
              MediaQuery.sizeOf(context).width -
              2 * (DotSpace.page + OnbSize.hintPad),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: style.copyWith(color: colors.onToast),
        ),
      ),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: above ? [pill, arrow] : [arrow, pill],
    );
  }
}

/// The arrow up at the circle (`.hint::before`, turned to point at it).
class _Arrow extends CustomPainter {
  const _Arrow(this.color, {this.down = false});

  final Color color;

  /// Pointing down at the circle, from a pill above it.
  final bool down;

  @override
  void paint(Canvas canvas, Size size) {
    final (tip, base) = down ? (size.height, 0.0) : (0.0, size.height);
    final path = Path()
      ..moveTo(0, base)
      ..lineTo(size.width / 2, tip)
      ..lineTo(size.width, base)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_Arrow old) => old.color != color || old.down != down;
}
