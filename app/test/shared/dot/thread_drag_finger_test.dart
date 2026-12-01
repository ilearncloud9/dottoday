import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/shared/dot/task_dot.dart';
import 'package:dottoday/shared/dot/thread.dart';
import 'package:dottoday/shared/dot/thread_drag.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/test_app.dart';

// ED-515: a drop lands where the finger is, whatever the row's height.
// Phone rows grow with their task (ED-419, up to 288), so reading the
// grabbed row's top put the drop far above a finger that held a long
// task low down.
final _long = ThreadTask(
  id: 'long',
  title: 'Long block',
  color: TaskColor.indigo,
  icon: TaskIcon.code,
  state: DotState.upcoming,
  timeRange: '9:00 – 12:00',
  startUtc: DateTime.utc(2026, 10, 21, 7),
  minutes: 180,
);
final _gap = ThreadGap(
  minutes: 240,
  startLabel: '12:00',
  addable: true,
  startUtc: DateTime.utc(2026, 10, 21, 10),
);
final _after = ThreadTask(
  id: 'after',
  title: 'After',
  color: TaskColor.coral,
  icon: TaskIcon.mail,
  state: DotState.upcoming,
  timeRange: '16:00 – 16:30',
  startUtc: DateTime.utc(2026, 10, 21, 14),
  minutes: 30,
);

void main() {
  testWidgets('a long task held low lifts its dot beside the finger (ED-515)', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final drops = <double>[];
    final spans = <DateTime>[];
    await tester.pumpWidget(
      testApp(
        Scaffold(
          body: SingleChildScrollView(
            child: Thread(
              entries: [
                const ThreadCap.wake('7:00'),
                ThreadTaskEntry(_long),
                _gap,
                ThreadTaskEntry(_after),
                const ThreadCap.bed('22:00'),
              ],
              actions: ThreadActions(
                drag: ThreadDrag(
                  onDrop: (id, span, f, _) {
                    drops.add(f);
                    spans.add(span.startUtc);
                  },
                  hintFor: (id, span, f) => null,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    final row = tester.getRect(find.byType(DraggableTaskRow).first);
    expect(row.height, greaterThan(200), reason: 'a phone row by length');
    // Hold the long task near its bottom, then put the finger on the
    // middle of the free time below it.
    final g = await tester.startGesture(Offset(row.center.dx, row.bottom - 12));
    await tester.pump(DotTouch.liftDelay + const Duration(milliseconds: 50));
    final gapRow = tester.getRect(
      find
          .ancestor(
            of: find.textContaining('free'),
            matching: find.byType(SpanDropTarget),
          )
          .first,
    );
    final target = Offset(row.center.dx, gapRow.center.dy);
    await g.moveTo(target);
    await tester.pump();
    // The lifted dot is the pointer (as before the redesign): at most
    // one dot above the finger, and the task lands where it is.
    final lifted = tester.getRect(find.byType(LiftedDot));
    final dot = lifted.height;
    expect(target.dy - lifted.top, lessThanOrEqualTo(dot + 1));
    expect(target.dy - lifted.top, greaterThanOrEqualTo(0));
    // The preview sits where the dot is, on the row under the finger.
    final at = ((lifted.top - gapRow.top) / gapRow.height).clamp(0.0, 1.0);
    final preview = tester.getRect(find.byType(LandingPreview));
    expect(preview.center.dy, closeTo(gapRow.top + at * gapRow.height, 2));
    await g.up();
    await tester.pumpAndSettle();
    expect(spans, [_gap.startUtc]);
    expect(drops.single, closeTo(at, 0.02));
  });
}
