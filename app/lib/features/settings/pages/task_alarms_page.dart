import 'dart:async';

import 'package:dottoday/core/clock/clock_provider.dart';
import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/router/app_routes.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/data/notifications/sound_names.gen.dart';
import 'package:dottoday/data/notifications/task_alarm_count.dart';
import 'package:dottoday/data/notifications/test_alarm.dart';
import 'package:dottoday/data/profile/profile_providers.dart';
import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/domain/notifications/sound_resolution.dart';
import 'package:dottoday/domain/notifications/task_alarm.dart';
import 'package:dottoday/features/settings/pages/page_frame.dart';
import 'package:dottoday/features/settings/widgets/alarm_device_row.dart';
import 'package:dottoday/features/settings/widgets/settings_change.dart';
import 'package:dottoday/features/settings/widgets/sound_tier_sheet.dart';
import 'package:dottoday/features/settings/widgets/task_alarm_status_group.dart';
import 'package:dottoday/shared/notifications/test_alarm_card.dart';
import 'package:dottoday/shared/pickers/alerts/task_alarm.dart';
import 'package:dottoday/shared/settings/settings_form.dart';
import 'package:dottoday/shared/settings/settings_group.dart';
import 'package:dottoday/shared/sheets/choice_sheet.dart';
import 'package:dottoday/shared/sounds/sound_options.dart';
import 'package:dottoday/shared/sounds/sound_sections.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Settings › Reminders › Task alarms (ED-526 step 4, ED-530): the switch
/// with how many alerts ring; while on, Alarm sounds on (Wake Up's one
/// device, ED-084), Alarm sound ("Same as Wake Up" until one is picked),
/// Vary the sound and Snooze length; Send a test alarm on a phone; the
/// footer. Built from Wake Up alarm's rows, as the owner approved.
class TaskAlarmsPage extends ConsumerWidget {
  const TaskAlarmsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(currentProfileProvider).value;
    if (profile == null) return const SizedBox.shrink();
    final t = DotTheme.of(context);
    final l10n = context.l10n;
    final settings = profile.settings;
    final on = settings.taskAlarms;
    final count = ref.watch(taskAlarmCountProvider).value;
    // As Wake Up's group: on a Mac/web form only the phone rings a test
    // and Alarm sounds on lives on Wake Up's page (ED-452).
    final form = settingsFormAt(context);
    return SettingsPageFrame(
      title: l10n.taskAlarmsRow,
      page: SettingsPage.taskAlarms,
      form: true,
      children: [
        if (on) const TaskAlarmStatusGroup(),
        SettingsGroup(
          caption: '',
          footer: l10n.taskAlarmsFooter,
          children: [
            SettingsRow(
              glyph: DotGlyphs.bell,
              tint: t.tasks[TaskColor.amber].ink,
              title: l10n.taskAlarmsSwitch,
              subtitle: count == null ? null : l10n.taskAlarmsCount(count),
              toggle: on,
              onToggle: (v) =>
                  changeSettings(context, (s) => s.copyWith(taskAlarms: v)),
            ),
            if (on) ...[
              if (!form) AlarmDeviceRow(profile: profile),
              SettingsRow(
                glyph: DotGlyphs.sound,
                tint: t.tasks[TaskColor.slate].ink,
                title: l10n.taskAlarmsSound,
                value: taskAlarmSoundName(l10n, settings),
                onTap: () => unawaited(_pickSound(context)),
              ),
              SettingsRow(
                glyph: DotGlyphs.repeat,
                tint: t.tasks[TaskColor.violet].ink,
                title: l10n.wakeUpVary,
                value: settings.taskAlarmVarySound ? l10n.wwdOn : l10n.wwdOff,
                formButton: l10n.settingsFormOpen(l10n.schChange),
                onTap: () => unawaited(
                  context.push(
                    AppRoutes.settingsPage(SettingsPage.taskAlarmVary),
                  ),
                ),
              ),
              SettingsRow(
                glyph: DotGlyphs.clock,
                tint: t.colors.accentText,
                title: l10n.wakeUpSnoozeLength,
                value: l10n.durationMinutes(settings.taskAlarmSnoozeMin),
                onTap: () => unawaited(_pickSnooze(context, settings)),
              ),
            ],
            if (!form)
              TestAlarmRow(
                title: l10n.wwdSendTestAlarm,
                action: true,
                onSend: ref.read(testAlarmProvider.notifier).sendTask,
                // Meant to ring after the phone is locked: leaving keeps it.
                onCancel: () async {},
                now: ref.read(clockProvider).nowUtc,
                afterNo: l10n.wakeUpTestLookHere,
              ),
          ],
        ),
        // The explainer, to read again (M21.4).
        SettingsGroup(
          caption: '',
          children: [
            SettingsRow(
              glyph: DotGlyphs.bulb,
              tint: t.tasks[TaskColor.sky].ink,
              title: l10n.taskAlarmsHowItWorks,
              onTap: () => unawaited(showTaskAlarmHowItWorks(context)),
            ),
          ],
        ),
      ],
    );
  }
}

/// The sound picker's "Same as Wake Up" (a stored null).
const _sameAsWakeUp = 'task_alarm.wake_up'; // l10n-ignore: a key, never shown

/// "Same as Wake Up", or the picked sound's name ("Dawn chorus").
String taskAlarmSoundName(AppLocalizations l10n, Settings settings) =>
    switch (settings.taskAlarmSoundId) {
      null => l10n.taskAlarmsSameAsWakeUp,
      final id => soundDisplayName(l10n, resolveStartSound(id)),
    };

/// Wake Up's sound list with "Same as Wake Up" first, which plays the
/// Wake Up sound.
Future<void> _pickSound(BuildContext context) {
  final l10n = context.l10n;
  final [start] = startSoundSections(l10n);
  return showSoundTierSheet(
    context,
    title: l10n.taskAlarmsSound,
    sections: [
      SoundSection(start.caption, [
        SoundOption(key: _sameAsWakeUp, label: l10n.taskAlarmsSameAsWakeUp),
        ...start.options,
      ]),
    ],
    selected: (s) => s.taskAlarmSoundId ?? _sameAsWakeUp,
    write: (s, key) =>
        s.copyWith(taskAlarmSoundId: key == _sameAsWakeUp ? null : key),
    preview: (s, key) => key == _sameAsWakeUp
        ? resolveStartSound(s.wakeUpSoundId ?? s.startSoundId).id
        : key,
  );
}

Future<void> _pickSnooze(BuildContext context, Settings settings) async {
  final l10n = context.l10n;
  final picked = await showChoiceSheet<int>(
    context,
    title: l10n.wakeUpSnoozeLength,
    selected: settings.taskAlarmSnoozeMin,
    options: [
      for (final m in taskAlarmSnoozeChoices)
        (value: m, label: l10n.durationMinutes(m), detail: null),
    ],
  );
  if (picked != null && context.mounted) {
    changeSettings(context, (s) => s.copyWith(taskAlarmSnoozeMin: picked));
  }
}
