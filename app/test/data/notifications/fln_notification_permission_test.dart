import 'package:dottoday/data/db/app_database.dart';
import 'package:dottoday/data/notifications/fln_notification_permission.dart';
import 'package:dottoday/domain/notifications/notification_permission.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';

// ED-534 follow-up: an iPhone set up from another one keeps the app's
// "asked" note, but iOS starts over and never asked. iOS's and macOS's own
// answer wins, so the app asks again instead of sending people to a
// Settings page with nothing to switch on.

const _channel = MethodChannel('dottoday/sound');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    // The note a migrated phone brings along.
    await db
        .into(db.localMeta)
        .insert(
          LocalMetaCompanion.insert(
            key: 'notification_permission_asked',
            value: 'true',
          ),
        );
  });
  tearDown(() async {
    debugDefaultTargetPlatformOverride = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, null);
    await db.close();
  });

  void answer(String status) => TestDefaultBinaryMessengerBinding
      .instance
      .defaultBinaryMessenger
      .setMockMethodCallHandler(_channel, (call) async {
        expect(call.method, 'permission');
        return status;
      });

  FlnNotificationPermission permission() =>
      FlnNotificationPermission(FlutterLocalNotificationsPlugin(), db);

  for (final platform in [TargetPlatform.iOS, TargetPlatform.macOS]) {
    test(
      '${platform.name}: the OS says never asked, whatever the note',
      () async {
        debugDefaultTargetPlatformOverride = platform;
        answer('notAsked');
        expect(await permission().status(), PermissionState.notAsked);
      },
    );
  }

  test('iOS: denied and granted as the OS has them', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    answer('denied');
    expect(await permission().status(), PermissionState.denied);
    answer('granted');
    expect(await permission().status(), PermissionState.granted);
  });
}
