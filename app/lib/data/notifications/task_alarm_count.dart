import 'package:dottoday/core/clock/clock_provider.dart';
import 'package:dottoday/data/profile/profile_providers.dart';
import 'package:dottoday/data/repositories/repository_providers.dart';
import 'package:dottoday/domain/entities/alert.dart';
import 'package:dottoday/domain/notifications/alarm_policy.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'task_alarm_count.g.dart';

/// How far ahead the Task alarms row counts: the notification planner's
/// horizon, so the count is what this device plans to ring.
const taskAlarmCountHorizon = Duration(days: 7);

/// Alerts of each active series, inherited by occurrences without their
/// own (`alerts` null, docs/05).
@riverpod
Stream<Map<String, List<Alert>>> seriesAlerts(Ref ref) async* {
  final profile = await ref.watch(localProfileProvider.future);
  yield* ref
      .read(seriesRepositoryProvider)
      .watchActive(profile.id)
      .map((all) => {for (final s in all) s.id: s.alerts});
}

/// The alerts set to Alarm on tasks in the next [taskAlarmCountHorizon]
/// (ED-530): Settings › Reminders › Task alarms' "2 alerts ring", series
/// alerts included.
@riverpod
Stream<int> taskAlarmCount(Ref ref) async* {
  final profile = await ref.watch(localProfileProvider.future);
  final seriesAlerts = await ref.watch(seriesAlertsProvider.future);
  final now = ref.read(clockProvider).nowUtc();
  yield* ref
      .read(occurrenceRepositoryProvider)
      .watchRange(profile.id, now, now.add(taskAlarmCountHorizon))
      .map((list) => countAlarmAlerts(list, now, seriesAlerts: seriesAlerts));
}
