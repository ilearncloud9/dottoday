import 'package:dottoday/data/notifications/notification_sync.dart';
import 'package:dottoday/data/notifications/task_alarm_arming.dart';
import 'package:dottoday/data/repositories/drift_occurrence_repository.dart';
import 'package:dottoday/data/repositories/drift_series_repository.dart';
import 'package:dottoday/data/repositories/drift_settings_repository.dart';
import 'package:dottoday/domain/entities/alert.dart';
import 'package:dottoday/domain/entities/enums.dart';
import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/domain/notifications/notification_planner.dart';
import 'package:dottoday/domain/notifications/planned_notification.dart';
import 'package:dottoday/domain/writes/write_batch.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../domain/fixtures.dart';
import '../../support/timeline_fakes.dart';
import '../writes/write_harness.dart';

// A task alert set to Alarm rings exactly once (ED-526, R-10): armed as an
// OS alarm, it is left off the notification path; where nothing arms it
// (no alarm path, or the app can't reach it yet), the notification rings.

void main() {
  setUpAll(initializeDateFormatting);
  final now = DateTime.utc(2026, 12, 1, 8);
  final start = DateTime.utc(2026, 12, 1, 9);

  late WriteHarness h;
  late FakeAlarmGateway alarms;
  late FakeGateway pending;

  Future<NotificationSync> setUpSync({bool phone = true}) async {
    h = WriteHarness(now);
    addTearDown(h.dispose);
    alarms = FakeAlarmGateway();
    pending = FakeGateway();
    await h.writes.apply(
      WriteBatch(
        userId: userId,
        profile: profileFixture().copyWith(
          tzId: 'UTC',
          settings: const Settings(),
        ),
        occurrences: [
          occurrenceFixture().copyWith(
            startUtc: start,
            tzId: 'UTC',
            alerts: const [
              Alert(kind: AlertKind.before, offsetMin: 10),
              Alert(kind: AlertKind.atStart, alarm: true),
            ],
          ),
        ],
      ),
    );
    await h.effects.idle;
    return NotificationSync(
      clock: h.clock,
      planner: NotificationPlanner(clock: h.clock),
      gateway: pending,
      occurrences: DriftOccurrenceRepository(h.db),
      series: DriftSeriesRepository(h.db),
      settings: DriftSettingsRepository(h.db),
      taskAlarms: TaskAlarmArming(alarms, h.db),
      ringsWakeUp: phone,
    );
  }

  // The task's alerts only, not the daily Wind Down reminder.
  List<DateTime> notified() => [
    for (final n in pending.pendingSet.values)
      if (n.purpose == NotificationPurpose.task) n.fireAtUtc,
  ]..sort();

  test('the Alarm alert is armed and not also a notification', () async {
    final sync = await setUpSync();
    await sync.resync(userId);
    expect(alarms.taskAlarms.map((a) => a.fireAtUtc), [start]);
    expect(notified(), [start.subtract(const Duration(minutes: 10))]);
  });

  test('no alarm path: it rings as a notification instead', () async {
    final sync = await setUpSync();
    alarms.arms = false;
    await sync.resync(userId);
    expect(notified(), [start.subtract(const Duration(minutes: 10)), start]);
  });

  test('a Mac or the web never arms one: both are notifications', () async {
    final sync = await setUpSync(phone: false);
    await sync.resync(userId);
    expect(alarms.taskAlarms, isEmpty);
    expect(notified(), hasLength(2));
  });
}
