import 'dart:io';

import 'package:dottoday/data/db/app_database.dart';
import 'package:dottoday/data/devices/device_remote.dart';
import 'package:dottoday/domain/devices/device.dart';
import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/shared/pickers/alerts/alarm_ring_line.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

// 24 → 25 (ED-535, server 0018): devices.alarms_allowed, unknown (null) on
// upgrade, rows kept; how it reads from the server and on a Mac.
void main() {
  test('a version 24 file gains alarms_allowed, null, rows kept', () async {
    final dir = await Directory.systemTemp.createTemp('dottoday-mig25');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/db.sqlite');
    final v24 = AppDatabase(NativeDatabase(file));
    await v24.customStatement(
      'INSERT INTO profiles (id, tz_id, locale, settings, created_at, '
      "updated_at) VALUES ('u', 'UTC', 'en', '{}', 0, 0)",
    );
    await v24.customStatement(
      'INSERT INTO devices (id, user_id, platform, form, can_ring, '
      "alarm_on, rings, last_seen_utc) VALUES ('d', 'u', 'ios', 'phone', "
      '1, 1, 1, 0)',
    );
    await v24.customStatement('ALTER TABLE devices DROP COLUMN alarms_allowed');
    await v24.customStatement('PRAGMA user_version = 24');
    await v24.close();

    final v25 = AppDatabase(NativeDatabase(file));
    addTearDown(v25.close);
    final row = await v25.select(v25.devicesTable).getSingle();
    expect(row.id, 'd');
    expect(row.alarmOn, isTrue);
    expect(row.alarmsAllowed, isNull);
  });

  test('the server row: alarms_allowed as sent, null from an older app', () {
    Map<String, dynamic> row([Object? allowed]) => {
      'id': 'd',
      'user_id': 'u',
      'platform': 'ios',
      'form': 'phone',
      'can_ring': true,
      'alarms_allowed': allowed,
      'last_seen_utc': '2026-12-02T09:00:00Z',
    };
    expect(deviceFromServer(row(false)).alarmsAllowed, isFalse);
    expect(deviceFromServer(row()).alarmsAllowed, isNull);
  });

  test("a Mac reads the phone's report; an older phone's, only through "
      'Wake Up', () {
    final phone = Device(
      id: 'd',
      userId: 'u',
      platform: DevicePlatform.ios,
      form: DeviceForm.phone,
      lastSeenUtc: DateTime.utc(2026, 12, 2),
      canRing: true,
    );
    const wakeOff = Settings();
    const wakeOn = Settings(wakeUpAlarm: true);
    expect(
      deviceAlarmsOff(wakeOff, phone.copyWith(alarmsAllowed: false)),
      isTrue,
    );
    expect(
      deviceAlarmsOff(wakeOff, phone.copyWith(alarmsAllowed: true)),
      isFalse,
    );
    expect(deviceAlarmsOff(wakeOff, phone), isFalse, reason: 'unknown');
    expect(deviceAlarmsOff(wakeOn, phone), isTrue, reason: 'Wake Up says');
  });
}
