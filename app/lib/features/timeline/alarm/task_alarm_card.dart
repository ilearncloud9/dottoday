import 'dart:async';

import 'package:dottoday/core/clock/clock_provider.dart';
import 'package:dottoday/core/editing/focus_task.dart';
import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/data/profile/settings_actions.dart';
import 'package:dottoday/data/repositories/repository_providers.dart';
import 'package:dottoday/data/trash/trash_providers.dart';
import 'package:dottoday/data/writes/write_providers.dart';
import 'package:dottoday/domain/entities/enums.dart';
import 'package:dottoday/domain/entities/occurrence.dart';
import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/domain/notifications/task_alarm.dart';
import 'package:dottoday/domain/writes/write_batch.dart';
import 'package:dottoday/features/timeline/state/late_actions.dart';
import 'package:dottoday/features/timeline/widgets/day_actions.dart';
import 'package:dottoday/shared/dot/task_dot.dart';
import 'package:dottoday/shared/sheets/app_sheet.dart';
import 'package:dottoday/shared/time/time_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;

/// What the card after a task alarm's Stop can do (ED-526 step 3).
enum TaskAlarmChoice { start, snooze, notToday }

/// Carries out a choice made on a task alarm (ED-526): iPhone's Stop opens
/// the card ([showTaskAlarmCard]); Android's ringing screen already had the
/// card's choices, so Start now opens Focus and Not today moves the task to
/// the Inbox, with Undo (M21.4 part 4).
Future<void> carryOutTaskAlarmEvent(
  BuildContext context,
  TaskAlarmEvent event,
) async {
  final choice = switch (event.kind) {
    TaskAlarmEventKind.stopped => null,
    TaskAlarmEventKind.start => TaskAlarmChoice.start,
    TaskAlarmEventKind.notToday => TaskAlarmChoice.notToday,
  };
  if (choice == null) return showTaskAlarmCard(context, event.occurrenceId);
  final container = ProviderScope.containerOf(context, listen: false);
  final profile = await readProfile(container);
  final task = await _planned(container, profile, event.occurrenceId);
  if (task == null || !context.mounted) return;
  await _choose(context, container, profile, task, choice);
}

/// Opens the card for task [id] over Today after its alarm was stopped
/// (ED-526 step 3, M21.4 part 3): Start now opens Focus, which records the
/// real start; Snooze rings the alarm again after the Task alarms page's
/// snooze length (ED-530); Not today moves the task to the Inbox, with
/// Undo. A task gone, done or skipped since gets no card. Dismissing it
/// leaves the task as it is. The page's test ([TaskAlarm.testOccurrenceId])
/// shows the card for "Test alarm", whose choices only close it.
Future<void> showTaskAlarmCard(BuildContext context, String id) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final profile = await readProfile(container);
  if (id == TaskAlarm.testOccurrenceId) {
    if (!context.mounted) return;
    final now = container.read(clockProvider).nowUtc();
    await _show(context, profile, _testTask(context, profile, now));
    return;
  }
  final task = await _planned(container, profile, id);
  if (task == null || !context.mounted) return;
  final choice = await _show(context, profile, task);
  if (choice == null || !context.mounted) return;
  await _choose(context, container, profile, task, choice);
}

/// Task [id] while it is still a planned, timed task; null once it is gone,
/// done, skipped or in the Inbox.
Future<Occurrence?> _planned(
  ProviderContainer container,
  Profile profile,
  String id,
) async {
  final task = await container
      .read(occurrenceRepositoryProvider)
      .findById(profile.id, id);
  if (task == null || task.deletedAt != null) return null;
  if (task.status != OccurrenceStatus.planned || task.startUtc == null) {
    return null;
  }
  return task;
}

Future<void> _choose(
  BuildContext context,
  ProviderContainer container,
  Profile profile,
  Occurrence task,
  TaskAlarmChoice choice,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final l10n = context.l10n;
  final now = container.read(clockProvider).nowUtc();
  switch (choice) {
    case TaskAlarmChoice.start:
      openFocus(context, task.id);
    case TaskAlarmChoice.snooze:
      // The planner rings a snoozed task with an Alarm alert as an alarm.
      final minutes = profile.settings.taskAlarmSnoozeMin;
      final snoozed = task.copyWith(
        snoozedUntilUtc: now.add(Duration(minutes: minutes)),
        updatedAt: now,
      );
      await container
          .read(writeUseCaseProvider)
          .apply(WriteBatch(userId: task.userId, occurrences: [snoozed]));
    case TaskAlarmChoice.notToday:
      reportUndoable(
        messenger,
        l10n,
        container.read(undoServiceProvider),
        await sendToInbox(container, [task]),
        message: (_) => l10n.snackMovedToInbox(task.title),
        tokenOf: (t) => t,
      );
  }
}

Future<TaskAlarmChoice?> _show(
  BuildContext context,
  Profile profile,
  Occurrence task,
) => showAppSheet<TaskAlarmChoice>(
  context: context,
  builder: (_) => TaskAlarmCard(
    task: task,
    location: tz.getLocation(task.tzId),
    use24h: profile.settings.use24h,
    snoozeMinutes: profile.settings.taskAlarmSnoozeMin,
  ),
);

/// The test's card: "Test alarm", now for half an hour, never written.
Occurrence _testTask(BuildContext context, Profile profile, DateTime now) =>
    Occurrence(
      id: TaskAlarm.testOccurrenceId,
      userId: profile.id,
      title: context.l10n.taskAlarmTestTitle,
      startUtc: now,
      tzId: profile.tzId,
      durationMin: 30,
      createdAt: now,
      updatedAt: now,
    );

/// The card's body: the task's dot and title, its time "· now", and the
/// three choices, the first filled. Pops with the [TaskAlarmChoice].
class TaskAlarmCard extends StatelessWidget {
  const TaskAlarmCard({
    required this.task,
    required this.location,
    required this.snoozeMinutes,
    this.use24h,
    super.key,
  });

  final Occurrence task;

  /// "Snooze N min": the Task alarms page's length (ED-530).
  final int snoozeMinutes;
  final tz.Location location;
  final bool? use24h;

  @override
  Widget build(BuildContext context) {
    final t = DotTheme.of(context);
    final l10n = context.l10n;
    final clock24 = use24hFor(context, use24h);
    String time(DateTime utc) =>
        timeOfUtc(context, location, utc, use24h: clock24);
    final range = l10n.threadTimeRange(
      time(task.startUtc!),
      time(task.endUtc!),
    );
    void pick(TaskAlarmChoice c) => Navigator.of(context).pop(c);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: DotSpace.m,
      children: [
        Row(
          spacing: DotSpace.m,
          children: [
            TaskDot(
              color: TaskColor.fromKey(task.colorKey),
              icon: TaskIcon.fromKey(task.iconKey),
              state: DotState.upcoming,
              label: task.title,
              size: DotSize.threadDot,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: t.styles.cardTitle.copyWith(color: t.colors.ink),
                  ),
                  Text(
                    l10n.taskAlarmCardWhen(range),
                    style: t.styles.rowMeta.copyWith(color: t.colors.secondary),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: DotSpace.xs),
        FilledButton(
          onPressed: () => pick(TaskAlarmChoice.start),
          child: Text(l10n.taskAlarmStartNow),
        ),
        OutlinedButton(
          onPressed: () => pick(TaskAlarmChoice.snooze),
          child: Text(l10n.taskAlarmSnoozeFor(snoozeMinutes)),
        ),
        TextButton(
          onPressed: () => pick(TaskAlarmChoice.notToday),
          child: Text(l10n.taskAlarmNotToday),
        ),
      ],
    );
  }
}
