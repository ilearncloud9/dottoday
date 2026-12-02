import 'package:dottoday/core/clock/clock_provider.dart';
import 'package:dottoday/data/profile/profile_providers.dart';
import 'package:dottoday/data/repositories/repository_providers.dart';
import 'package:dottoday/domain/notifications/alarm_policy.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'task_alarm_count.g.dart';

/// How far ahead the Task alarms row counts: the notification planner's
/// horizon, so the count is what this device plans to ring.
const taskAlarmCountHorizon = Duration(days: 7);

/// The alerts set to Alarm on tasks in the next [taskAlarmCountHorizon]
/// (ED-530): Settings › Reminders › Task alarms' "2 alerts ring".
@riverpod
Stream<int> taskAlarmCount(Ref ref) async* {
  final profile = await ref.watch(localProfileProvider.future);
  final now = ref.read(clockProvider).nowUtc();
  yield* ref
      .read(occurrenceRepositoryProvider)
      .watchRange(profile.id, now, now.add(taskAlarmCountHorizon))
      .map((list) => countAlarmAlerts(list, now));
}
