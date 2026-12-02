import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/data/notifications/sound_files.dart';
import 'package:dottoday/domain/notifications/alarm_capabilities.dart';
import 'package:dottoday/domain/notifications/exact_alarms.dart';
import 'package:dottoday/domain/notifications/notification_health.dart';
import 'package:dottoday/domain/notifications/notification_permission.dart';
import 'package:dottoday/domain/notifications/task_alarm.dart';
import 'package:dottoday/domain/notifications/wake_up_alarm.dart';
import 'package:dottoday/domain/wake_up/wake_up_day.dart';
import 'package:flutter/services.dart';

/// [AlarmGateway] over the permissions Dottoday already reads and the
/// `dottoday/alarm` channel (docs/15 W1, ADR-0017): on Android
/// `WakeUpAlarms` (exact alarm clock, ringing service, full-screen screen),
/// on iPhone `AlarmBridge` (AlarmKit, iOS 26+). A missing handler (macOS,
/// the web, tests, a background engine) arms nothing and reads as allowed,
/// so no screen shows a problem it can't explain.
final class OsAlarmGateway implements AlarmGateway {
  const OsAlarmGateway({
    required this.platform,
    required this.permission,
    required this.exactAlarms,
    MethodChannel channel = const MethodChannel('dottoday/alarm'),
  }) : _channel = channel;

  final HealthPlatform platform;
  final NotificationPermission permission;
  final ExactAlarms exactAlarms;
  final MethodChannel _channel;

  @override
  Future<AlarmCapabilities> capabilities() async => alarmCapabilities(
    platform: platform,
    permission: await permission.status(),
    fullScreenIntent: await _fullScreenIntent(),
    exactAlarms: await exactAlarms.allowed(),
    alarmKit: await _alarmKit(),
  );

  @override
  Future<Set<DateTime>?> sync(
    List<WakeUpAlarm> alarms, {
    Set<String> startedDays = const {},
  }) async {
    if (!_native) return const {};
    try {
      final armed = await _channel.invokeListMethod<int>('sync', {
        'alarms': [for (final a in alarms) _toChannel(a)],
        'started': startedDays.toList(),
      });
      return {
        for (final ms in armed ?? const <int>[])
          DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true),
      };
    } on MissingPluginException {
      return null;
    }
  }

  @override
  Future<bool> disarmAll() async {
    if (!_native) return true;
    try {
      await _channel.invokeMethod<void>('disarmAll');
      return true;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<bool> test(WakeUpAlarm alarm) async {
    if (!_native) return false;
    try {
      return await _channel.invokeMethod<bool>('test', _toChannel(alarm)) ??
          false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<List<AlarmEvent>> drainEvents() async {
    if (!_native) return const [];
    try {
      final raw = await _channel.invokeListMethod<Map<Object?, Object?>>(
        'drainEvents',
      );
      return [
        for (final e in raw ?? const <Map<Object?, Object?>>[]) ?_event(e),
      ];
    } on MissingPluginException {
      return const [];
    }
  }

  @override
  Future<void> dismiss(String id) async {
    if (!_native) return;
    try {
      await _channel.invokeMethod<void>('dismiss', {'id': id});
    } on MissingPluginException {
      return;
    }
  }

  @override
  Future<void> keepMission(String id) async {
    if (!_native) return;
    try {
      await _channel.invokeMethod<void>('keepMission', {'id': id});
    } on MissingPluginException {
      return;
    }
  }

  @override
  Future<Set<int>?> syncTaskAlarms(
    List<TaskAlarm> alarms, {
    required Set<String> live,
  }) async {
    if (!_native) return const {};
    try {
      final armed = await _channel.invokeListMethod<int>('syncTasks', {
        'alarms': [for (final a in alarms) _taskToChannel(a)],
        'live': live.toList(),
      });
      return {...?armed};
    } on MissingPluginException {
      return null;
    }
  }

  @override
  Future<bool> testTaskAlarm(TaskAlarm alarm) async {
    if (!_native) return false;
    try {
      return await _channel.invokeMethod<bool>(
            'testTask',
            _taskToChannel(alarm),
          ) ??
          false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<bool> disarmTaskAlarms() async {
    if (!_native) return true;
    try {
      await _channel.invokeMethod<void>('disarmTasks');
      return true;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<List<TaskAlarmEvent>> drainTaskAlarmEvents() async {
    if (!_native) return const [];
    try {
      final raw = await _channel.invokeListMethod<Map<Object?, Object?>>(
        'drainTaskEvents',
      );
      return [
        for (final e in raw ?? const <Map<Object?, Object?>>[])
          if ((
                e['occurrenceId'],
                TaskAlarmEventKind.values.asNameMap()[e['kind']],
              )
              case (final String id, final TaskAlarmEventKind kind))
            (occurrenceId: id, kind: kind),
      ];
    } on MissingPluginException {
      return const [];
    }
  }

  /// A task alarm for the channel: iOS reads the AlarmKit fields, Android
  /// the ringing screen's words too (ED-526 step 3).
  Map<String, Object> _taskToChannel(TaskAlarm a) => {
    'id': a.id,
    'notificationId': a.notificationId,
    'occurrenceId': a.occurrenceId,
    'fireAtMs': a.fireAtUtc.millisecondsSinceEpoch,
    'sound': platform == HealthPlatform.iphone
        ? appleSoundFile(a.sound)
        : androidSoundResource(a.sound),
    'title': a.title,
    'stop': a.stopLabel,
    'snooze': a.snoozeLabel,
    'snoozeMin': a.snoozeMinutes,
    'line': a.line,
    'start': a.startLabel,
    'snoozeFor': a.snoozeForLabel,
    'notToday': a.notTodayLabel,
    'minimal': a.minimal,
    if (a.taskStartUtc case final start?)
      'taskStartMs': start.millisecondsSinceEpoch,
  };

  AlarmEvent? _event(Map<Object?, Object?> e) {
    final kind = AlarmEventKind.values.asNameMap()[e['kind']];
    final at = e['atMs'];
    final id = e['id'];
    if (kind == null || at is! int || id is! String) return null;
    return AlarmEvent(
      id,
      kind,
      DateTime.fromMillisecondsSinceEpoch(at, isUtc: true),
      mission: e['mission'] as String?,
    );
  }

  /// Only phones arm; the Mac and the web keep the notification path.
  bool get _native => platform.isPhone;

  Map<String, Object> _toChannel(WakeUpAlarm a) => {
    'id': a.id,
    'fireAtMs': a.fireAtUtc.millisecondsSinceEpoch,
    'sound': platform == HealthPlatform.iphone
        ? appleSoundFile(a.sound)
        : androidSoundResource(a.sound),
    'title': a.title,
    'body': a.body,
    'stop': a.stopLabel,
    'snooze': a.snoozeLabel,
    'snoozeMin': a.snoozeMinutes,
    'snoozeLimit': a.snoozeLimit,
    'rampSec': a.rampSeconds,
    'minimal': a.minimal,
    // The Wake Up Check, armed by the OS at "I'm up" (15 W3); 0 = none.
    'checkMin': a.check?.minutes ?? 0,
    'checkTitle': a.check?.title ?? '',
    'checkBody': a.check?.body ?? '',
    'checkStart': a.check?.startLabel ?? '',
    'checkTarget': a.check?.occurrenceId ?? '',
    'checkLoud': a.check?.loud ?? false,
    // The mission (15 §8): '' = none; only after a snooze, or every ring.
    'mission': a.mission?.kind.name ?? '',
    'missionAfterSnooze': a.mission?.afterSnooze ?? false,
    // The day's dots round the day dot (E-R2-19-B), in each theme's shade.
    'arcs': [
      for (final arc in a.arcs)
        {
          'from': arc.from,
          'to': arc.to,
          'light': TaskColor.fromKey(arc.colorKey).color.toARGB32(),
          'dark': TaskColor.fromKey(arc.colorKey).dark.toARGB32(),
        },
    ],
  };

  @override
  Future<void> fix(AlarmBlocker blocker) async {
    switch (blocker) {
      case AlarmBlocker.notAPhone:
        return;
      case AlarmBlocker.permissionDenied:
        if (await permission.status() == PermissionState.notAsked) {
          await permission.request();
        } else {
          await permission.openSettings();
        }
      case AlarmBlocker.fullScreenIntentRevoked:
        await _channel.invokeMethod<void>('openFullScreenIntentSettings');
      case AlarmBlocker.exactAlarmDenied:
        await exactAlarms.request();
      case AlarmBlocker.alarmsDenied:
        await _channel.invokeMethod<void>('allowAlarms');
      case AlarmBlocker.osTooOld:
        await _channel.invokeMethod<void>('openSoftwareUpdate');
    }
  }

  @override
  Future<void> requestAuthorization({bool promptOnly = false}) async {
    if (platform == HealthPlatform.android) {
      if (promptOnly || await exactAlarms.allowed()) return;
      return exactAlarms.request();
    }
    if (await _alarmKit() != AlarmKitStatus.notAsked) return;
    try {
      await _channel.invokeMethod<void>('allowAlarms');
    } on MissingPluginException {
      return;
    }
  }

  Future<AlarmKitStatus> _alarmKit() async {
    if (!_native) return AlarmKitStatus.unsupported;
    try {
      final name = await _channel.invokeMethod<String>('alarmKitStatus');
      return AlarmKitStatus.values.asNameMap()[name] ??
          AlarmKitStatus.unsupported;
    } on MissingPluginException {
      return AlarmKitStatus.unsupported;
    }
  }

  Future<bool> _fullScreenIntent() async {
    if (platform != HealthPlatform.android) return true;
    try {
      return await _channel.invokeMethod<bool>('canUseFullScreenIntent') ??
          true;
    } on MissingPluginException {
      return true;
    }
  }
}
