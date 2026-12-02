import 'dart:async';

import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/data/devices/device_providers.dart';
import 'package:dottoday/data/notifications/permission_providers.dart';
import 'package:dottoday/data/profile/profile_providers.dart';
import 'package:dottoday/domain/devices/alarm_device.dart';
import 'package:dottoday/domain/devices/device.dart';
import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/domain/notifications/alarm_capabilities.dart';
import 'package:dottoday/shared/settings/device_label.dart';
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

/// This device is the one that rings, but [blocker] keeps it from ringing
/// as an alarm: the line says so and offers Allow (M21.4).
final class RingsHereBlocked extends AlarmRingLine {
  const RingsHereBlocked(this.blocker);
  final AlarmBlocker blocker;
}

/// Another device rings: [device] is its kind ("iPhone"), or null when
/// none is chosen and this one can't ring (a Mac, the web). [alarmsOff]:
/// that device reports Dottoday's alarms off, to be fixed there (M21.4).
final class RingsElsewhere extends AlarmRingLine {
  const RingsElsewhere(this.device, {this.alarmsOff = false});
  final String? device;
  final bool alarmsOff;
}

/// The ring line's words.
String alarmRingText(AppLocalizations l10n, AlarmRingLine line) =>
    switch (line) {
      RingsHere(loud: true) => l10n.taskAlarmRingsLoud,
      RingsHere() => l10n.taskAlarmRingsHere,
      RingsHereBlocked(:final blocker) => switch (blocker) {
        AlarmBlocker.permissionDenied => l10n.taskAlarmOffNotifications,
        AlarmBlocker.exactAlarmDenied => l10n.taskAlarmOffExact,
        AlarmBlocker.fullScreenIntentRevoked => l10n.taskAlarmOffFullScreen,
        _ => l10n.taskAlarmOffAlarms,
      },
      RingsElsewhere(:final device?) => l10n.taskAlarmRingsOn(device),
      RingsElsewhere() => l10n.taskAlarmRingsPhone,
    };

/// The Task alarms page's card for [line], or null when nothing is in the
/// way: this device's blocker, or the ringing device's alarms off.
String? taskAlarmsBlockedText(AppLocalizations l10n, AlarmRingLine line) =>
    switch (line) {
      RingsHereBlocked(:final blocker) => switch (blocker) {
        AlarmBlocker.permissionDenied => l10n.taskAlarmsOffNotifications,
        AlarmBlocker.exactAlarmDenied => l10n.taskAlarmsOffExact,
        AlarmBlocker.fullScreenIntentRevoked => l10n.taskAlarmsOffFullScreen,
        _ => l10n.taskAlarmsOffAlarms,
      },
      RingsElsewhere(:final device?, alarmsOff: true) =>
        l10n.wwdDeviceAlarmsOff(device),
      _ => null,
    };

/// What keeps task alarms from ringing as alarms here, or null: the first
/// blocker but an older iPhone's (a loud alert, [RingsHere.loud]).
AlarmBlocker? taskAlarmBlocker(AlarmCapabilities caps) => caps.ringBlocker;

/// Whether [device] (the one that rings) says its alarms can't ring as
/// alarms. It reports that itself (ED-535); an older app doesn't, and then
/// only Wake Up's report can say, while Wake Up is on.
///
/// ```dart
/// deviceAlarmsOff(settings, phone.copyWith(alarmsAllowed: false)); // true
/// ```
bool deviceAlarmsOff(Settings settings, Device device) {
  if (!device.canRing) return false;
  return switch (device.alarmsAllowed) {
    final allowed? => !allowed,
    null => settings.wakeUpAlarm && !device.alarmOn,
  };
}

/// Allow on a blocked line: the OS's prompt or settings page for
/// [blocker], then the capabilities are read again.
Future<void> fixTaskAlarmBlocker(
  BuildContext context,
  AlarmBlocker blocker,
) async {
  final c = taskAlarmContainer(context);
  if (c == null) return;
  await c.read(alarmGatewayProvider).fix(blocker);
  c.invalidate(alarmCapabilitiesNowProvider);
}

/// The app's container when [context] has one; null in a bare test app.
ProviderContainer? taskAlarmContainer(BuildContext context) => context
    .findAncestorWidgetOfExactType<UncontrolledProviderScope>()
    ?.container;

/// Where this account's task alarms ring, seen from this device (ED-084:
/// the one in "Alarm sounds on"; before one is chosen every phone rings).
/// Null without the app's providers (a widget test): no line is shown.
Future<AlarmRingLine?> alarmRingLine(BuildContext context) async {
  final c = taskAlarmContainer(context);
  if (c == null) return null;
  final l10n = context.l10n;
  final profile = c.read(currentProfileProvider).value;
  if (profile == null) return null;
  final caps = await c.read(alarmCapabilitiesNowProvider.future);
  final canRing = !caps.blockers.contains(AlarmBlocker.notAPhone);
  final self = await c.read(selfDeviceIdProvider(profile.id).future);
  final settings = profile.settings;
  if (ringsOnThisDevice(settings, canRing: canRing, deviceId: self)) {
    if (taskAlarmBlocker(caps) case final blocker?) {
      return RingsHereBlocked(blocker);
    }
    // Only an iPhone on iOS 16–25 can't ring through silent.
    return RingsHere(loud: caps.blockers.contains(AlarmBlocker.osTooOld));
  }
  final chosen = settings.alarmDeviceId;
  if (chosen == null) return const RingsElsewhere(null);
  final devices = await c.read(devicesProvider(profile.id).future);
  final device = devices.where((d) => d.id == chosen).firstOrNull;
  if (device == null) return const RingsElsewhere(null);
  return RingsElsewhere(
    deviceKind(l10n, device),
    alarmsOff: deviceAlarmsOff(settings, device),
  );
}

/// "Alarms ring on your iPhone. Here it's a notification." under the
/// alerts (ED-526); nothing until it is known. When something keeps them
/// from ringing, it says so: Allow here, or where to fix it (M21.4).
class AlarmRingLineView extends StatefulWidget {
  const AlarmRingLineView({super.key});

  @override
  State<AlarmRingLineView> createState() => _AlarmRingLineViewState();
}

// Leaf state: the line is read again after Allow and on resume, when the
// OS may have changed what is allowed.
class _AlarmRingLineViewState extends State<AlarmRingLineView>
    with WidgetsBindingObserver {
  Future<AlarmRingLine?>? _line;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _line ??= alarmRingLine(context);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _reread();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _reread() {
    if (!mounted) return;
    final line = alarmRingLine(context);
    setState(() {
      _line = line;
    });
  }

  Future<void> _allow(AlarmBlocker blocker) async {
    await fixTaskAlarmBlocker(context, blocker);
    _reread();
  }

  @override
  Widget build(BuildContext context) {
    final t = DotTheme.of(context);
    final l10n = context.l10n;
    final style = t.styles.rowMeta.copyWith(color: t.colors.secondary);
    return FutureBuilder<AlarmRingLine?>(
      future: _line,
      builder: (context, snap) => switch (snap.data) {
        null => const SizedBox.shrink(),
        final line => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(alarmRingText(l10n, line), style: style),
            if (line case RingsElsewhere(alarmsOff: true))
              Text(taskAlarmsBlockedText(l10n, line)!, style: style),
            if (line case RingsHereBlocked(:final blocker))
              TextButton(
                onPressed: () => unawaited(_allow(blocker)),
                child: Text(l10n.healthFixAllow),
              ),
          ],
        ),
      },
    );
  }
}
