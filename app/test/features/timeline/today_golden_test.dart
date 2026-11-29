// Goldens are baselined on macOS; CI runs them on a macOS runner (docs/09 M0.8).
@Tags(['golden'])
library;

import 'package:dottoday/core/editing/editing_task.dart';
import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/domain/wake_up/one_thing.dart';
import 'package:dottoday/features/timeline/editor/editor_panel.dart';
import 'package:dottoday/features/timeline/state/task_selection.dart';
import 'package:dottoday/features/timeline/state/today_selection.dart';
import 'package:dottoday/features/timeline/today_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:timezone/data/latest.dart' as tz_data;

import '../../support/dot_golden.dart';
import '../../support/reveal_hint_fakes.dart';
import '../../support/timeline_fakes.dart';

/// Today at 09:22 in Berlin on the demo day (T1, `Main`).
Widget _today({
  TodayView? view,
  DateTime? date,
  Set<String>? picked,
  String? editing,
  String? oneThing,
  bool hints = false,
  bool threeDays = false,
}) => ProviderScope(
  overrides: [
    if (editing != null)
      editingTaskProvider.overrideWith(() => _Editing(editing)),
    if (view != null) todaySelectionProvider.overrideWith(() => _Fixed(view)),
    if (picked != null)
      taskSelectionProvider.overrideWith(
        () => _Picked(
          Picked({for (final id in picked) id: DateTime(2026, 10, 21)}),
        ),
      ),
    ...timelineOverrides(
      now: DateTime.utc(2026, 10, 21, 7, 22),
      // No hint retired: Today's tip row shows (M19.1's tinted bar).
      revealHints: hints ? FakeRevealHintRepository([]) : null,
      learningMeta: captionPutAway(DateTime(2026, 10, 21)),
      occurrences: FakeOccurrenceRepository(
        demoDayRows(DateTime(2026, 10, 21)),
      ),
      subtasks: FakeSubtaskRepository(demoDaySubtasks(DateTime(2026, 10, 21))),
      profile: testProfile(
        settings: Settings(
          use24h: false,
          firstDayOfWeek: 7,
          oneThing: oneThing == null
              ? null
              : OneThing(date: '2026-10-21', occurrenceId: oneThing),
        ),
      ).copyWith(displayName: 'Kody'),
    ),
  ],
  child: editing == null
      ? TodayScreen(date: date, threeDays: threeDays)
      : EditorPanelFrame(
          child: TodayScreen(date: date, threeDays: threeDays),
        ),
);

/// A selection pinned to [view] (month open / another month).
final class _Fixed extends TodaySelection {
  _Fixed(this.view);

  final TodayView view;

  @override
  TodayView build() => view;
}

/// The editor panel open on [id].
final class _Editing extends EditingTask {
  _Editing(this.id);

  final String id;

  @override
  String? build() => id;
}

/// Multi-select pinned to [picked].
final class _Picked extends TaskSelection {
  _Picked(this.picked);

  final Picked picked;

  @override
  Picked build() => picked;
}

/// Ids of the demo day's tasks called [titles].
Set<String> _ids(List<String> titles) => {
  for (final o in demoDayRows(DateTime(2026, 10, 21)))
    if (titles.contains(o.title)) o.id,
};

void main() {
  setUpAll(() async {
    tz_data.initializeTimeZones();
    await loadAppFonts();
  });
  goldenMatrix(
    'today',
    a11yVariants: true,
    height: 844,
    widths: const {'compact', 'medium'},
    build: (_) => _today(),
  );
  // Today's one thing (docs/15 §8, M17.7b): the accent ring outside the
  // dot and "Your one thing" in the row's small text.
  goldenMatrix(
    'today_one_thing',
    height: 1100,
    widths: const {'compact', 'expanded'},
    build: (_) => _today(oneThing: _ids(['Design review']).single),
  );
  // T5: the Mac/web three-day spread (`A-mac-today-alt1-spread`, M3e.1).
  goldenMatrix(
    'today_spread',
    height: 800,
    widths: const {'expanded', 'expanded_min'},
    build: (_) => _today(threeDays: true),
  );
  // E1 as the Mac/web panel (`A-mac-editor`, M3e.5).
  goldenMatrix(
    'today_editor_panel',
    height: 1000,
    widths: const {'expanded'},
    // Tablets edit in option D's panel (ED-273): this is the Mac's.
    platform: TargetPlatform.macOS,
    build: (_) => _today(editing: _ids(['Deep work: roadmap']).single),
  );
  // The editor floating over Today below 1160 (ED-167, ED-168).
  goldenMatrix(
    'today_editor_floating',
    height: 1000,
    widths: const {'expanded_float'},
    platform: TargetPlatform.macOS,
    build: (_) => _today(editing: _ids(['Deep work: roadmap']).single),
  );
  // A phone in landscape (R2-41, ED-347): H1 keeps the phone layout, the
  // day in a 640 column.
  goldenMatrix(
    'today_landscape',
    height: 402,
    widths: const {'landscape'},
    build: (_) => _today(),
  );
  // Multi-select (docs/03 §3.2, R-05): two picked, the bar at the bottom.
  goldenMatrix(
    'today_selecting',
    height: 844,
    widths: const {'compact', 'expanded'},
    build: (_) => _today(picked: _ids(['Team standup', 'Deep work: roadmap'])),
  );
  // T2: the month pulled open over today (`A-ios-today-month`). The
  // spread has no pull-open; Mac/web Month is its own page (M3e.4).
  goldenMatrix(
    'today_month_open',
    a11yVariants: true,
    height: 1000,
    widths: const {'compact', 'medium'},
    build: (_) => _today(view: (monthOpen: true, month: null)),
  );
  // T3: planning a future month, a free day picked (`A-ios-future-month`).
  goldenMatrix(
    'today_future_month',
    height: 1000,
    widths: const {'compact', 'medium', 'expanded'},
    // The picked day is the address, `/day/2026-12-14` (ED-097).
    build: (_) => _today(
      date: DateTime(2026, 12, 14),
      view: (monthOpen: true, month: null),
    ),
  );
  // E-Phones' Android Today (M19.1): the top app bar's title, Sync and the
  // profile bare, "Wed" over the date with a tonal pill.
  goldenMatrix(
    'today_android',
    a11yVariants: true,
    height: 844,
    widths: const {'compact'},
    platform: TargetPlatform.android,
    build: (_) => _today(),
  );
  // E-Phones' empty day in the thread, away from today (M19.1): "‹ Today",
  // the free hours, the line and the actions; iPhone and Android.
  for (final (name, platform) in [
    ('today_empty_day', TargetPlatform.iOS),
    ('today_empty_day_android', TargetPlatform.android),
  ]) {
    goldenMatrix(
      name,
      height: 1000,
      widths: const {'compact'},
      platform: platform,
      build: (_) => _today(date: DateTime(2026, 12, 14)),
    );
  }
  // Full's tip on E-Phones' tinted bar (M19.1), with 200 % text and RTL.
  goldenMatrix(
    'today_hint',
    height: 844,
    widths: const {'compact'},
    a11yVariants: true,
    build: (_) => _today(hints: true),
  );
}
