import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/data/devices/device_providers.dart';
import 'package:dottoday/data/notifications/permission_providers.dart';
import 'package:dottoday/data/profile/profile_providers.dart';
import 'package:dottoday/data/profile/settings_actions.dart';
import 'package:dottoday/domain/devices/alarm_device.dart';
import 'package:dottoday/domain/notifications/alarm_capabilities.dart';
import 'package:dottoday/shared/settings/device_label.dart';
import 'package:dottoday/shared/sheets/app_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Where task alarms ring, as the Alerts sheet and the explainer say it
/// (ED-526): on this device, on another named one, or (a Mac or the web
/// with none chosen) on "your phone".
sealed class AlarmRingLine {
  const AlarmRingLine();
}

/// This device rings; [loud] when it can only play a loud alert (iOS
/// 16–25), not ring through silent.
final class RingsHere extends AlarmRingLine {
  const RingsHere({this.loud = false});
  final bool loud;
}

/// Another device rings: [device] is its kind ("iPhone"), or null when
/// none is chosen and this one can't ring (a Mac, the web).
final class RingsElsewhere extends AlarmRingLine {
  const RingsElsewhere(this.device);
  final String? device;
}

/// The ring line's words.
String alarmRingText(AppLocalizations l10n, AlarmRingLine line) =>
    switch (line) {
      RingsHere(loud: true) => l10n.taskAlarmRingsLoud,
      RingsHere() => l10n.taskAlarmRingsHere,
      RingsElsewhere(:final device?) => l10n.taskAlarmRingsOn(device),
      RingsElsewhere() => l10n.taskAlarmRingsPhone,
    };

/// The app's container when [context] has one; null in a bare test app.
ProviderContainer? _container(BuildContext context) => context
    .findAncestorWidgetOfExactType<UncontrolledProviderScope>()
    ?.container;

/// Where this account's task alarms ring, seen from this device (ED-084:
/// the one in "Alarm sounds on"; before one is chosen every phone rings).
/// Null without the app's providers (a widget test): no line is shown.
Future<AlarmRingLine?> alarmRingLine(BuildContext context) async {
  final c = _container(context);
  if (c == null) return null;
  final l10n = context.l10n;
  final profile = c.read(currentProfileProvider).value;
  if (profile == null) return null;
  final caps = await c.read(alarmCapabilitiesNowProvider.future);
  final canRing = !caps.blockers.contains(AlarmBlocker.notAPhone);
  final self = await c.read(selfDeviceIdProvider(profile.id).future);
  final settings = profile.settings;
  if (ringsOnThisDevice(settings, canRing: canRing, deviceId: self)) {
    // Only an iPhone on iOS 16–25 can't ring through silent; alarms not
    // asked for yet ring once iOS has asked (when the first one is armed).
    return RingsHere(loud: caps.blockers.contains(AlarmBlocker.osTooOld));
  }
  final chosen = settings.alarmDeviceId;
  if (chosen == null) return const RingsElsewhere(null);
  final devices = await c.read(devicesProvider(profile.id).future);
  final device = devices.where((d) => d.id == chosen).firstOrNull;
  return RingsElsewhere(device == null ? null : deviceKind(l10n, device));
}

/// Asks before the first alert becomes an alarm (ED-526): the explainer,
/// once per account. True to go ahead; false keeps a notification. Without
/// the app's providers it goes ahead (a widget test).
Future<bool> confirmTaskAlarm(BuildContext context) async {
  final c = _container(context);
  if (c == null) return true;
  final settings = c.read(currentProfileProvider).value?.settings;
  if (settings?.taskAlarmsExplained ?? false) return true;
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

/// The explainer's body (ED-526): what happens, in four lines as Wake
/// Up's (ED-344), this device's line, then Make it an alarm and Keep it a
/// notification. The OS asks for its permission right after a yes. An
/// iPhone on iOS 16–25 ([RingsHere.loud]) gets the board's loud-alert
/// wording instead, its silent line in place of the ring line (ED-530);
/// Android gets the board's own lines (M21.4 part 4).
class TaskAlarmExplain extends StatelessWidget {
  const TaskAlarmExplain({this.line, super.key});

  final AlarmRingLine? line;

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
