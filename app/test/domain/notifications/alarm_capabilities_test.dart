import 'package:dottoday/domain/notifications/alarm_capabilities.dart';
import 'package:dottoday/domain/notifications/notification_health.dart';
import 'package:dottoday/domain/notifications/notification_permission.dart';
import 'package:flutter_test/flutter_test.dart';

// The Wake Up alarm's tier per device (docs/15 §2, W1a): one answer every
// surface reads.

void main() {
  const granted = PermissionState.granted;

  test('Mac and the web: rings on the phone', () {
    for (final p in [HealthPlatform.mac, HealthPlatform.web]) {
      expect(
        alarmCapabilities(platform: p, permission: granted),
        const AlarmCapabilities(AlarmTier.none, [AlarmBlocker.notAPhone]),
      );
    }
  });

  test('notifications off: nothing rings, allow is the fix', () {
    for (final p in [HealthPlatform.android, HealthPlatform.iphone]) {
      expect(
        alarmCapabilities(platform: p, permission: PermissionState.denied),
        const AlarmCapabilities(AlarmTier.none, [
          AlarmBlocker.permissionDenied,
        ]),
      );
    }
  });

  test('iPhone on the existing path: time-sensitive', () {
    expect(
      alarmCapabilities(platform: HealthPlatform.iphone, permission: granted),
      const AlarmCapabilities(AlarmTier.timeSensitive),
    );
  });

  test('Android: alarm with the full-screen intent, heads-up without', () {
    expect(
      alarmCapabilities(platform: HealthPlatform.android, permission: granted),
      const AlarmCapabilities(AlarmTier.alarm),
    );
    expect(
      alarmCapabilities(
        platform: HealthPlatform.android,
        permission: granted,
        fullScreenIntent: false,
        exactAlarms: false,
      ),
      const AlarmCapabilities(AlarmTier.headsUp, [
        AlarmBlocker.exactAlarmDenied,
        AlarmBlocker.fullScreenIntentRevoked,
      ]),
    );
  });

  // Android starts the ringing service only from an exact alarm, so with
  // "Alarms & reminders" off Wake Up rings as a notification, which Do Not
  // Disturb and silent mode quiet; it is fixed first.
  test('exact alarms off: a ringing notification, Allow first', () {
    expect(
      alarmCapabilities(
        platform: HealthPlatform.android,
        permission: granted,
        exactAlarms: false,
      ),
      const AlarmCapabilities(AlarmTier.headsUp, [
        AlarmBlocker.exactAlarmDenied,
      ]),
    );
  });

  test('health: a Wake Up row only for someone who uses it, on a phone', () {
    List<HealthCheck> rows(HealthPlatform p, AlarmCapabilities? wakeUp) =>
        notificationHealth(
          HealthInputs(platform: p, permission: granted, wakeUp: wakeUp),
        ).where((c) => c.kind == HealthCheckKind.wakeUp).toList();
    expect(rows(HealthPlatform.android, null), isEmpty);
    expect(
      rows(HealthPlatform.mac, const AlarmCapabilities(AlarmTier.none)),
      isEmpty,
    );
    expect(
      rows(
        HealthPlatform.android,
        const AlarmCapabilities(AlarmTier.headsUp, [
          AlarmBlocker.fullScreenIntentRevoked,
        ]),
      ).single.level,
      HealthLevel.problem,
    );
    expect(
      rows(
        HealthPlatform.iphone,
        const AlarmCapabilities(AlarmTier.timeSensitive),
      ).single.level,
      HealthLevel.info,
    );
    expect(
      rows(
        HealthPlatform.android,
        const AlarmCapabilities(AlarmTier.alarm),
      ).single.level,
      HealthLevel.ok,
    );
  });

  group('iPhone with AlarmKit (W1b)', () {
    AlarmCapabilities iphone(
      AlarmKitStatus kit, {
      PermissionState permission = PermissionState.granted,
    }) => alarmCapabilities(
      platform: HealthPlatform.iphone,
      permission: permission,
      alarmKit: kit,
    );

    test('allowed: the alarm tier, even with notifications off', () {
      expect(
        iphone(AlarmKitStatus.authorized),
        const AlarmCapabilities(AlarmTier.alarm),
      );
      expect(
        iphone(AlarmKitStatus.authorized, permission: PermissionState.denied),
        const AlarmCapabilities(AlarmTier.alarm),
      );
    });

    test('not asked or turned off: allowing alarms is the first fix; only '
        'never asked can still show iOS\'s question (M21.4)', () {
      for (final kit in [AlarmKitStatus.notAsked, AlarmKitStatus.denied]) {
        final askable = kit == AlarmKitStatus.notAsked;
        expect(
          iphone(kit),
          AlarmCapabilities(AlarmTier.timeSensitive, const [
            AlarmBlocker.alarmsDenied,
          ], askable),
        );
        expect(
          iphone(kit, permission: PermissionState.denied),
          AlarmCapabilities(AlarmTier.none, const [
            AlarmBlocker.alarmsDenied,
            AlarmBlocker.permissionDenied,
          ], askable),
        );
      }
    });

    test('below iOS 26: an update is offered only where one exists', () {
      expect(
        iphone(AlarmKitStatus.needsUpdate),
        const AlarmCapabilities(AlarmTier.timeSensitive, [
          AlarmBlocker.osTooOld,
        ]),
      );
      expect(
        iphone(AlarmKitStatus.unsupported),
        const AlarmCapabilities(AlarmTier.timeSensitive),
      );
    });
  });

  group('Wake Up warnings (battery, Do Not Disturb)', () {
    const granted = PermissionState.granted;
    HealthCheck row({
      AlarmCapabilities wakeUp = const AlarmCapabilities(AlarmTier.alarm),
      bool battery = false,
      bool dnd = false,
    }) => notificationHealth(
      HealthInputs(
        platform: HealthPlatform.android,
        permission: granted,
        batteryRestricted: battery,
        dndAlarmsBlocked: dnd,
        wakeUp: wakeUp,
      ),
    ).singleWhere((c) => c.kind == HealthCheckKind.wakeUp);

    test('none: the row is fine', () {
      expect(row().level, HealthLevel.ok);
      expect(row().wakeUpWarning, isNull);
    });

    test('Do Not Disturb first, then battery; each a problem', () {
      expect(
        row(battery: true, dnd: true).wakeUpWarning,
        WakeUpWarning.dndBlocksAlarms,
      );
      expect(row(battery: true).wakeUpWarning, WakeUpWarning.batteryRestricted);
      expect(row(battery: true).level, HealthLevel.problem);
    });

    test("a tier blocker's fix comes first", () {
      final blocked = row(
        dnd: true,
        wakeUp: const AlarmCapabilities(AlarmTier.headsUp, [
          AlarmBlocker.fullScreenIntentRevoked,
        ]),
      );
      expect(blocked.wakeUpWarning, isNull);
      expect(blocked.level, HealthLevel.problem);
    });
  });
}
