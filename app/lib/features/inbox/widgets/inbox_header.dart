import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/shared/duration/duration_chips.dart';
import 'package:flutter/material.dart';

/// "Inbox" over "3 unscheduled · 1 h 20 of work" (E-R2-13, ED-295), with
/// [trailing] at the end of the title's row: on phones, Today's Search,
/// Sync and profile (owner, ED-519).
class InboxHeader extends StatelessWidget {
  const InboxHeader({
    required this.count,
    required this.minutes,
    this.trailing,
    super.key,
  });

  final int count;
  final int minutes;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final t = DotTheme.of(context);
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titleRow(
          Semantics(
            header: true,
            child: Text(l10n.navInbox, style: t.styles.pageTitle),
          ),
        ),
        Text(
          l10n.inboxSummary(count, formatDurationShort(l10n, minutes)),
          style: t.styles.body.copyWith(color: t.colors.secondary),
        ),
      ],
    );
  }

  /// The title and [trailing] on one row while they fit; at large text
  /// the buttons drop under it, at the end.
  Widget _titleRow(Widget title) {
    final end = trailing;
    if (end == null) return title;
    return OverflowBar(
      alignment: MainAxisAlignment.spaceBetween,
      overflowAlignment: OverflowBarAlignment.end,
      overflowSpacing: DotSpace.xs,
      children: [
        IntrinsicWidth(child: title),
        // Level with Today's: its row ends 8 from the edge, the Inbox's
        // list 20, so the buttons reach into that margin.
        Builder(
          builder: (context) {
            final rtl = Directionality.of(context) == TextDirection.rtl;
            final dx = (DotSpace.page - DotSpace.s) * (rtl ? -1 : 1);
            return Transform.translate(offset: Offset(dx, 0), child: end);
          },
        ),
      ],
    );
  }
}
