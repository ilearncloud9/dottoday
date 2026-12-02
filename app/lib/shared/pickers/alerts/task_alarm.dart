import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/data/devices/device_providers.dart';
import 'package:dottoday/data/notifications/permission_providers.dart';
import 'package:dottoday/data/profile/profile_providers.dart';
import 'package:dottoday/data/profile/settings_actions.dart';
import 'package:dottoday/domain/devices/device.dart';
import 'package:dottoday/shared/pickers/alerts/alarm_ring_line.dart';
import 'package:dottoday/shared/sheets/app_sheet.dart';
import 'package:flutter/material.dart';

export 'alarm_ring_line.dart';

/// Asks before the first alert becomes an alarm (ED-526): the explainer,
/// once per account. True to go ahead; false keeps a notification. Without
/// the app's providers it goes ahead (a widget test).
Future<bool> confirmTaskAlarm(BuildContext context) async {
  final c = taskAlarmContainer(context);
  if (c == null) return true;
  final settings = c.read(currentProfileProvider).value?.settings;
  if (settings?.taskAlarmsExplained ?? false) return _askThisDevice(context);
  final line = await alarmRingLine(context);
  if (!context.mounted) return false;
  final loud = line is RingsHere && line.loud;
  final yes = await showAppSheet<bool>(
    context: context,
    title: loud
        ? context.l10n.taskAlarmLoudTitle
        : context.l10n.taskAlarmExplainTitle,
    builder: (_) => TaskAlarmExplain(line: line),
  );
  if (yes != true) return false;
  await updateSettings(c, (s) => s.copyWith(taskAlarmsExplained: true));
  // Then the OS's own question, once (iOS 26+'s alarm prompt; elsewhere
  // nothing opens by itself).
  await c.read(alarmGatewayProvider).requestAuthorization(promptOnly: true);
  c.invalidate(alarmCapabilitiesNowProvider);
  return true;
}

/// Once the account has seen the explainer: an iPhone or iPad whose iOS
/// never asked about Dottoday's alarms gets one short sheet, then iOS's
/// question (M21.4). False ("Not now") keeps the alert a notification.
Future<bool> _askThisDevice(BuildContext context) async {
  final c = taskAlarmContainer(context)!;
  final caps = await c.read(alarmCapabilitiesNowProvider.future);
  if (!caps.askable || !context.mounted) return true;
  final l10n = context.l10n;
  final tablet = c.read(deviceIdentityProvider).form == DeviceForm.tablet;
  final yes = await showAppSheet<bool>(
    context: context,
    title: l10n.taskAlarmDeviceTitle(
      tablet ? l10n.deviceIpad : l10n.deviceIphone,
    ),
    builder: (_) => const TaskAlarmDeviceAsk(),
  );
  if (yes != true) return false;
  await c.read(alarmGatewayProvider).requestAuthorization(promptOnly: true);
  c.invalidate(alarmCapabilitiesNowProvider);
  return true;
}

/// The per-device sheet's body: one line, Continue and Not now.
class TaskAlarmDeviceAsk extends StatelessWidget {
  const TaskAlarmDeviceAsk({super.key});

  @override
  Widget build(BuildContext context) {
    final t = DotTheme.of(context);
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: DotSpace.m,
      children: [
        Text(
          l10n.taskAlarmDeviceBody,
          style: t.styles.body.copyWith(color: t.colors.ink),
        ),
        const SizedBox(height: DotSpace.xs),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.taskAlarmDeviceContinue),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.taskAlarmDeviceNotNow),
        ),
      ],
    );
  }
}

/// The Task alarms page's "How task alarms work" (M21.4): the explainer's
/// lines for this device, with Done.
Future<void> showTaskAlarmHowItWorks(BuildContext context) async {
  final line = await alarmRingLine(context);
  if (!context.mounted) return;
  await showAppSheet<void>(
    context: context,
    title: context.l10n.taskAlarmsHowItWorks,
    builder: (_) => TaskAlarmExplain(line: line, reread: true),
  );
}

/// The explainer's body (ED-526): what happens, in four lines as Wake
/// Up's (ED-344), this device's line, then Make it an alarm and Keep it a
/// notification. The OS asks for its permission right after a yes. An
/// iPhone on iOS 16–25 ([RingsHere.loud]) gets the board's loud-alert
/// wording instead, its silent line in place of the ring line (ED-530);
/// Android gets the board's own lines (M21.4 part 4).
class TaskAlarmExplain extends StatelessWidget {
  const TaskAlarmExplain({this.line, this.reread = false, super.key});

  final AlarmRingLine? line;

  /// Opened again from the Task alarms page: Done in place of the choice.
  final bool reread;

  @override
  Widget build(BuildContext context) {
    final t = DotTheme.of(context);
    final l10n = context.l10n;
    final body = t.styles.body.copyWith(color: t.colors.ink);
    final loud = switch (line) {
      RingsHere(:final loud) => loud,
      _ => false,
    };
    final android = Theme.of(context).platform == TargetPlatform.android;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: DotSpace.m,
      children: [
        for (final text in _lines(l10n, loud: loud, android: android))
          Text(text, style: body),
        if (line case final l? when !loud)
          Text(
            alarmRingText(l10n, l),
            style: t.styles.rowMeta.copyWith(color: t.colors.secondary),
          ),
        const SizedBox(height: DotSpace.xs),
        if (reread)
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.taskAlarmsHowDone),
          )
        else ...[
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              loud ? l10n.taskAlarmLoudConfirm : l10n.taskAlarmExplainConfirm,
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.taskAlarmExplainKeep),
          ),
        ],
      ],
    );
  }

  /// What happens, as the board words it: iOS 26+'s alarm, an older
  /// iPhone's loud alert (ED-530), or Android's full-screen alarm with its
  /// three choices, which has no "Stop opens the task" line (M21.4 part 4).
  static List<String> _lines(
    AppLocalizations l10n, {
    required bool loud,
    required bool android,
  }) => switch ((loud, android)) {
    (true, _) => [
      l10n.taskAlarmLoudPlays,
      l10n.taskAlarmLoudSilent,
      l10n.taskAlarmExplainOff,
    ],
    (false, true) => [
      l10n.taskAlarmExplainRingsAndroid,
      l10n.taskAlarmExplainKeepsAndroid,
      l10n.taskAlarmExplainOff,
    ],
    (false, false) => [
      l10n.taskAlarmExplainRings,
      l10n.taskAlarmExplainKeeps,
      l10n.taskAlarmExplainStop,
      l10n.taskAlarmExplainOff,
    ],
  };
}
