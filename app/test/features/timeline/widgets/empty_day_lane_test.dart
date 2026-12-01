import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/features/timeline/widgets/day_foot_inset.dart';
import 'package:dottoday/features/timeline/widgets/empty_day_actions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tz_data;

import '../../../support/test_app.dart';
import '../../../support/timeline_fakes.dart';

/// ED-520: the empty day's buttons below the thread keep clear of Day ▾,
/// which floats at the day's foot (the start on Android and the web, the
/// end on iPhone).
void main() {
  setUpAll(tz_data.initializeTimeZones);

  Future<Rect> drop(
    WidgetTester tester, {
    required double lane,
    required bool atEnd,
  }) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: timelineOverrides(now: DateTime.utc(2026, 10, 21, 11)),
        child: testApp(
          Scaffold(
            body: DayFootInset(
              extra: 0,
              lane: lane,
              laneAtEnd: atEnd,
              child: EmptyDayActions(date: DateTime(2026, 10, 21), inset: true),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return tester.getRect(find.text('Drop a routine').first);
  }

  testWidgets('Android and the web: the buttons start right of Day ▾', (
    tester,
  ) async {
    final label = await drop(tester, lane: 110, atEnd: false);
    final pill = tester.getRect(
      find
          .ancestor(
            of: find.text('Drop a routine'),
            matching: find.byType(InkWell),
          )
          .first,
    );
    expect(pill.left, greaterThanOrEqualTo(110));
    expect(label.right, lessThanOrEqualTo(390));
  });

  testWidgets('iPhone: the buttons stop before Day ▾ at the end', (
    tester,
  ) async {
    await drop(tester, lane: 110, atEnd: true);
    final pill = tester.getRect(
      find
          .ancestor(
            of: find.text('Drop a routine'),
            matching: find.byType(InkWell),
          )
          .first,
    );
    expect(pill.right, lessThanOrEqualTo(390 - 110));
    expect(pill.left, DotSize.liveDot + DotSpace.xl);
  });

  testWidgets('too little room (large text): as before, full width', (
    tester,
  ) async {
    await drop(tester, lane: 300, atEnd: true);
    final pill = tester.getRect(
      find
          .ancestor(
            of: find.text('Drop a routine'),
            matching: find.byType(InkWell),
          )
          .first,
    );
    expect(pill.width, DotSize.emptyActionWidth);
  });
}
