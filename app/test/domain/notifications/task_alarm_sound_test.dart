import 'package:dottoday/domain/entities/alert.dart';
import 'package:dottoday/domain/entities/enums.dart';
import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/domain/notifications/alarm_policy.dart';
import 'package:dottoday/domain/notifications/task_alarm.dart';
import 'package:dottoday/domain/notifications/wake_up_alarm.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fixtures.dart';

// The Task alarms page (ED-530): what a task alarm plays, and the count
// its row shows.

void main() {
  final day = DateTime(2026, 12, 2);

  group('taskAlarmSound', () {
    test('unset: the Wake Up sound, varied with it', () {
      const s = Settings(wakeUpSoundId: 'start.bells');
      expect(taskAlarmSound(s, day).id, 'start.bells');
      final varied = s.copyWith(wakeUpVarySound: true);
      expect(taskAlarmSound(varied, day), wakeUpSound(varied, day));
    });

    test('its own sound', () {
      const s = Settings(
        wakeUpSoundId: 'start.bells',
        taskAlarmSoundId: 'start.rain',
      );
      expect(taskAlarmSound(s, day).id, 'start.rain');
    });

    test('varied: its own set, the same cue all day, another the next', () {
      const s = Settings(
        taskAlarmVarySound: true,
        taskAlarmRotationIds: ['start.rain', 'start.bells'],
      );
      final cues = {
        for (var d = 0; d < 4; d++)
          taskAlarmSound(s, day.add(Duration(days: d))).id,
      };
      expect(cues, {'start.rain', 'start.bells'});
      expect(
        taskAlarmSound(s, day).id,
        taskAlarmSound(s, day.add(const Duration(hours: 20))).id,
      );
    });
  });

  group('countAlarmAlerts', () {
    final now = DateTime.utc(2026, 12, 2, 8);
    final task = occurrenceFixture().copyWith(
      startUtc: now.add(const Duration(hours: 1)),
      alerts: const [
        Alert(kind: AlertKind.before, offsetMin: 10, alarm: true),
        Alert(kind: AlertKind.atStart, alarm: true),
        Alert(kind: AlertKind.atEnd),
      ],
    );

    test('counts each alert set to Alarm on tasks ahead', () {
      expect(countAlarmAlerts([task], now), 2);
    });

    test('started, done, deleted or Inbox tasks count none', () {
      expect(
        countAlarmAlerts([
          task.copyWith(startUtc: now),
          task.copyWith(status: OccurrenceStatus.done),
          task.copyWith(deletedAt: now),
          task.copyWith(startUtc: null),
        ], now),
        0,
      );
    });

    test("a repeat without its own alerts counts its series' (M21.4 "
        'part 5)', () {
      final repeat = task.copyWith(alerts: null, seriesId: 's1');
      expect(countAlarmAlerts([repeat], now), 0);
      expect(
        countAlarmAlerts(
          [repeat],
          now,
          seriesAlerts: {
            's1': const [Alert(kind: AlertKind.atStart, alarm: true)],
          },
        ),
        1,
      );
    });
  });
}
