import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/domain/entities/occurrence.dart';
import 'package:dottoday/domain/scheduling/inbox_plan.dart';
import 'package:dottoday/features/inbox/state/inbox_state.dart';
import 'package:dottoday/features/inbox/widgets/inbox_sort.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The filters, then "Sort: added" at the row's end (E-R2-13). The
/// filters scroll sideways when they need the room, so Sort stays on
/// their line; with large text Sort goes under them.
class InboxFilterRow extends StatelessWidget {
  const InboxFilterRow({super.key});

  @override
  Widget build(BuildContext context) {
    const chips = _FadingChips(child: InboxFilters());
    if (MediaQuery.textScalerOf(context).scale(1) > DotSize.stackAbove) {
      return const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          chips,
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: InboxSortButton(),
          ),
        ],
      );
    }
    return const Row(
      spacing: DotSpace.s,
      children: [
        Expanded(child: chips),
        InboxSortButton(),
      ],
    );
  }
}

/// The chips' sideways scroll, faded at an edge that has more beyond it,
/// so a chip cut by Sort reads as "more" (ED-183; M21 finding).
class _FadingChips extends StatefulWidget {
  const _FadingChips({required this.child});

  final Widget child;

  @override
  State<_FadingChips> createState() => _FadingChipsState();
}

class _FadingChipsState extends State<_FadingChips> {
  final _scroll = ScrollController();
  var _before = false;
  var _after = false;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  bool _update(ScrollMetrics m) {
    final before = m.pixels > m.minScrollExtent;
    final after = m.pixels < m.maxScrollExtent;
    if (before != _before || after != _after) {
      setState(() {
        _before = before;
        _after = after;
      });
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    // A mask: only the alpha counts, so the ink stands in for "opaque".
    const clear = Colors.transparent;
    final solid = DotTheme.of(context).colors.ink.withValues(alpha: 1);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final start = _before ? clear : solid;
    final end = _after ? clear : solid;
    final fade = DotSpace.xl / 2;
    return NotificationListener<ScrollMetricsNotification>(
      onNotification: (n) => _update(n.metrics),
      child: NotificationListener<ScrollNotification>(
        onNotification: (n) => _update(n.metrics),
        child: ShaderMask(
          blendMode: BlendMode.dstIn,
          shaderCallback: (rect) => LinearGradient(
            colors: rtl
                ? [end, solid, solid, start]
                : [start, solid, solid, end],
            stops: [0, fade / rect.width, 1 - fade / rect.width, 1],
          ).createShader(rect),
          child: SingleChildScrollView(
            controller: _scroll,
            scrollDirection: Axis.horizontal,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

/// All / Under 30 min / Fits today (`A-android-inbox`; E-R2-13 draws All
/// and Fits today, and the owner kept Under 30 min, M20.2 part 1).
class InboxFilters extends ConsumerWidget {
  const InboxFilters({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final picked = ref.watch(inboxFilterChoiceProvider);
    final labels = {
      InboxFilter.all: l10n.inboxFilterAll,
      InboxFilter.under30: l10n.inboxFilterUnder30,
      InboxFilter.fitsToday: l10n.inboxFilterFits,
    };
    return Wrap(
      spacing: DotSpace.s,
      runSpacing: DotSpace.s,
      children: [
        for (final MapEntry(key: f, value: label) in labels.entries)
          FilterChip(
            label: Text(label),
            selected: f == picked,
            shape: dotChipShape(context),
            onSelected: (_) =>
                ref.read(inboxFilterChoiceProvider.notifier).pick(f),
          ),
      ],
    );
  }
}

/// The open [items] [filter] keeps; "Fits today" needs [room] (none yet
/// = nothing fits).
List<Occurrence> filtered(
  Iterable<Occurrence> items,
  InboxFilter filter,
  DayRoom? room,
) => [
  for (final o in openItems(items))
    if (switch (filter) {
      InboxFilter.all => true,
      InboxFilter.under30 => o.durationMin < 30,
      InboxFilter.fitsToday =>
        room?.slotsFor(o.durationMin).isNotEmpty ?? false,
    })
      o,
];
