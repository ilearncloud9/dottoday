import 'dart:math' as math;

import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/layout/app_layout.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/data/layout/layout_providers.dart';
import 'package:dottoday/data/sync/sync_providers.dart';
import 'package:dottoday/domain/layout/feature_id.dart';
import 'package:dottoday/features/timeline/low_energy/low_energy_state.dart';
import 'package:dottoday/features/timeline/low_energy/low_energy_view.dart';
import 'package:dottoday/features/timeline/state/today_selection.dart';
import 'package:dottoday/features/timeline/widgets/all_day_chips.dart';
import 'package:dottoday/features/timeline/widgets/day_foot_inset.dart';
import 'package:dottoday/features/timeline/widgets/day_menu_chip.dart';
import 'package:dottoday/features/timeline/widgets/day_page.dart';
import 'package:dottoday/features/timeline/widgets/reveal_hint_row.dart';
import 'package:dottoday/features/timeline/widgets/today_header.dart';
import 'package:dottoday/features/timeline/widgets/today_menu.dart';
import 'package:dottoday/features/timeline/widgets/today_month.dart';
import 'package:dottoday/features/timeline/widgets/today_prompt.dart';
import 'package:dottoday/features/timeline/widgets/today_week_strip.dart';
import 'package:dottoday/shared/dot/day_pager.dart';
import 'package:dottoday/shared/dot/week_strip.dart';
import 'package:dottoday/shared/layout/scroll_away_header.dart';
import 'package:dottoday/shared/navigation/native_bar.dart';
import 'package:dottoday/shared/sync/first_sync_row.dart';
import 'package:dottoday/shared/sync/sync_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// How far the pager reaches each side of today (docs/10 §3 `DayPager`).
const pagerReachDays = 365;

/// Phones and medium widths: header, week strip (or month), all-day

/// Full on a phone in portrait: Day ▾ floats over the day (E-Phones,
/// ED-093); landscape, tablets and Minimal keep the header's ⋯.
bool watchDayChip(BuildContext context, WidgetRef ref) =>
    watchOnScreen(ref, FeatureId.dayMenuExtras) &&
    AppLayout.classOf(context) == WidthClass.compact &&
    !AppLayout.isShort(context);

/// Day ▾'s height: 48, or its words' line at large text.
double dayChipHeight(BuildContext context) {
  final style = DotTheme.of(context).styles.button;
  final line =
      MediaQuery.textScalerOf(context).scale(style.fontSize ?? DotSpace.l) *
      (style.height ?? 1);
  return math.max(DotTouch.android, line + 2 * DotSpace.xs);
}

/// Day ▾'s width: its label and chevron in their padding (ED-520).
double dayChipWidth(BuildContext context) {
  final t = DotTheme.of(context);
  final label = TextPainter(
    text: TextSpan(text: context.l10n.workspaceDay, style: t.styles.button),
    textScaler: MediaQuery.textScalerOf(context),
    textDirection: Directionality.of(context),
    maxLines: 1,
  )..layout();
  final width = label.width + DotSpace.xs + DotSize.rowIcon + 2 * DotSpace.l;
  label.dispose();
  return width;
}

/// What scrolls at the day's foot ends this far above the shell's insets,
/// so Day ▾ stays in view (E-R2-23 §4).
double dayChipClearance(BuildContext context) =>
    DotSpace.l + dayChipHeight(context) + DotSpace.s;

/// Day ▾'s bottom above the day's own bottom edge: over the floating bar,
/// which sits on the system's inset.
double dayChipBottom(BuildContext context) =>
    // Inside iOS's tab bar controller the safe area already holds the bar
    // (ED-518).
    (SystemTabBarInset.of(context) ? 0 : DotSize.androidBar) +
    DotSpace.l +
    MediaQuery.viewPaddingOf(context).bottom;

/// Where a card floating at the day's foot ends, from that same edge: 16
/// above Day ▾, so Day ▾ stays in view and tappable (ED-505 A; the board
/// drew the evening card over it).
double dayChipFloat(BuildContext context) =>
    dayChipBottom(context) + dayChipHeight(context) + DotSpace.l;

/// chips and the day pager of full-width sheets (`Main`, ADR-0015).
class TodayCompact extends ConsumerWidget {
  const TodayCompact({
    super.key,
    required this.shown,
    required this.today,
    required this.month,
    required this.firstDayOfWeek,
    required this.onSelect,
  });

  final DateTime shown;
  final DateTime today;
  final DateTime month;
  final int firstDayOfWeek;
  final ValueChanged<DateTime> onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Full on a phone in portrait: Day ▾ floats over the day (E-Phones,
    // ED-093); landscape, tablets and Minimal keep the header's ⋯.
    final chip = watchDayChip(context, ref);
    final day = _column(context, ref, menu: !chip);
    if (!chip) return day;
    final ios = DotIdiom.of(context) == DotIdiom.cupertino;
    return Stack(
      children: [
        // What sits at the day's foot (the reality insight) clears Day ▾
        // (E-R2-23 §4).
        DayFootInset(
          extra: dayChipClearance(context),
          // The empty day's buttons keep clear of Day ▾ (ED-520).
          lane: dayChipWidth(context) + DotSpace.s,
          laneAtEnd: ios,
          child: day,
        ),
        PositionedDirectional(
          start: ios ? null : DotSpace.page,
          end: ios ? DotSpace.page : null,
          // Above the floating bar, which sits over the system's inset.
          bottom: dayChipBottom(context),
          child: TodayMenu(
            date: shown,
            today: today,
            button: const DayMenuChip(),
          ),
        ),
      ],
    );
  }

  Widget _column(BuildContext context, WidgetRef ref, {required bool menu}) {
    final view = ref.watch(todaySelectionProvider);
    final base = _day(today, -pagerReachDays);
    // Low-energy mode (11 D2, M12.2): the header and today's next dot,
    // in place of the strip and the pager.
    if (watchLowEnergy(ref)) {
      return Column(
        children: [
          TodayHeader(
            date: today,
            today: today,
            menu: menu,
            monthOpen: false,
            month: DateTime(today.year, today.month),
            onToday: () => onSelect(today),
          ),
          Expanded(child: LowEnergyView(today: today)),
        ],
      );
    }
    return ScrollAwayHeader(
      header: _header(context, ref, view, menu: menu),
      body: Padding(
        padding: const EdgeInsets.only(top: DotSpace.xs),
        // A medium-width window keeps the sheet at a readable width
        // rather than stretching rows across it (ADR-0015).
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: DotSize.readableColumn),
            child: DayPager(
              itemCount: pagerReachDays * 2 + 1,
              initialIndex: _index(base, shown),
              onChanged: (i) => onSelect(_day(base, i)),
              itemBuilder: (context, i) =>
                  DayPage(date: _day(base, i), today: today, page: true),
            ),
          ),
        ),
      ),
    );
  }

  /// Everything above the day: at large text it scrolls away with the
  /// day (M21.2 F1).
  Widget _header(
    BuildContext context,
    WidgetRef ref,
    TodayView view, {
    required bool menu,
  }) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      TodayHeader(
        date: shown,
        today: today,
        menu: menu,
        monthOpen: view.monthOpen,
        month: month,
        onToday: () => onSelect(today),
      ),
      _MonthOrStrip(
        open: view.monthOpen,
        month: TodayMonth(
          month: month,
          shown: shown,
          today: today,
          onSelect: onSelect,
          onMonth: ref.read(todaySelectionProvider.notifier).showMonth,
        ),
        // Phone landscape folds the strip into the title row (ED-347):
        // the title opens the month there.
        strip: AppLayout.isShort(context)
            ? const SizedBox.shrink()
            : TodayWeekStrip(
                shown: shown,
                today: today,
                firstDayOfWeek: firstDayOfWeek,
                monthOpen: view.monthOpen,
                onSelect: onSelect,
              ),
      ),
      // Offline or changes that need you, under the strip (E-G4-7 B2);
      // the first sync's progress while the day fills in (A2).
      const SyncBanner(),
      if (ref.watch(firstSyncProvider) case final p?) FirstSyncRow(progress: p),
      AllDayChips(date: shown),
      TodayPrompt(
        date: shown,
        today: today,
        hint: RevealHintRow(today: today),
      ),
    ],
  );

  /// Calendar day [i] pages after [base]; DateTime arithmetic on local
  /// year/month/day so DST never shifts it.
  static DateTime _day(DateTime base, int i) =>
      DateTime(base.year, base.month, base.day + i);

  /// Whole days from [base] to [d], counted on UTC dates so a 23 h DST day
  /// still counts as one.
  static int _index(DateTime base, DateTime d) => DateTime.utc(
    d.year,
    d.month,
    d.day,
  ).difference(DateTime.utc(base.year, base.month, base.day)).inDays;
}

/// The week strip, or the month pulled open in its place with the handle
/// under it (`A-ios-today-month`). The swap springs open over the motion
/// token's slow duration, and is instant under reduced motion (§2.4).
class _MonthOrStrip extends ConsumerWidget {
  const _MonthOrStrip({
    required this.open,
    required this.month,
    required this.strip,
  });

  final bool open;
  final Widget month;
  final Widget strip;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final motion = DotTheme.of(context).motion;
    final child = open
        ? Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              month,
              PullHandle(
                open: true,
                onPull: ref.read(todaySelectionProvider.notifier).toggleMonth,
              ),
            ],
          )
        : strip;
    // AnimatedSize with a zero duration re-dirties its own layout and
    // asserts, so reduced motion skips it rather than zeroing it.
    if (motion.isReduced) return child;
    return AnimatedSize(
      duration: motion.slow,
      curve: motion.spring,
      alignment: Alignment.topCenter,
      child: child,
    );
  }
}
