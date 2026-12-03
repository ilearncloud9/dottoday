import 'package:dottoday/data/layout/reduce_transparency.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Reduce Transparency, which Flutter does not report (ED-248 C): asked of
/// iOS, macOS and Android over `dottoday/reduce_transparency`, false
/// elsewhere.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('dottoday/reduce_transparency');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    messenger.setMockMethodCallHandler(channel, null);
  });

  Future<List<bool>> read(ProviderContainer container, int count) async {
    final seen = <bool>[];
    final sub = container.listen(
      reduceTransparencyProvider,
      (_, next) => next.whenData(seen.add),
      fireImmediately: true,
    );
    for (var i = 0; i < 20 && seen.length < count; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    sub.close();
    return seen;
  }

  // Box 172: Android has no Reduce Transparency; its high-contrast text
  // (HighContrastBridge.kt) makes the frosted bar solid instead.
  test('Android: high-contrast text, asked of the platform', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'get');
      return true;
    });
    final container = ProviderContainer();
    addTearDown(container.dispose);
    expect(await read(container, 1), [true]);
  });

  test('Windows and Linux: false, the platform is not asked', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    var asked = false;
    messenger.setMockMethodCallHandler(channel, (_) async {
      asked = true;
      return true;
    });
    final container = ProviderContainer();
    addTearDown(container.dispose);
    expect(await read(container, 1), [false]);
    expect(asked, isFalse);
  });

  test('iOS without the native side: false', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final container = ProviderContainer();
    addTearDown(container.dispose);
    expect(await read(container, 1), [false]);
  });

  test('iOS: the setting now, then its changes', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'get');
      return true;
    });
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final seen = <bool>[];
    final sub = container.listen(
      reduceTransparencyProvider,
      (_, next) => next.whenData(seen.add),
      fireImmediately: true,
    );
    addTearDown(sub.close);
    for (var i = 0; i < 20 && seen.isEmpty; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    expect(seen, [true]);
    await messenger.handlePlatformMessage(
      channel.name,
      channel.codec.encodeMethodCall(const MethodCall('changed', false)),
      (_) {},
    );
    await Future<void>.delayed(Duration.zero);
    expect(seen, [true, false]);
  });

  // QA box 186 (ED-536): Flutter reports Increase Contrast on iOS, not on
  // macOS, so the Mac asks for it on the same channel.
  test('Mac: Increase Contrast now, then its changes', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => call.method == 'contrast',
    );
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final seen = <bool>[];
    final sub = container.listen(
      macIncreaseContrastProvider,
      (_, next) => next.whenData(seen.add),
      fireImmediately: true,
    );
    addTearDown(sub.close);
    for (var i = 0; i < 20 && seen.isEmpty; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    expect(seen, [true]);
    await messenger.handlePlatformMessage(
      channel.name,
      channel.codec.encodeMethodCall(const MethodCall('contrast', false)),
      (_) {},
    );
    await Future<void>.delayed(Duration.zero);
    expect(seen, [true, false]);
  });

  test('iOS: Increase Contrast is left to Flutter, not asked', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final asked = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      asked.add(call.method);
      return true;
    });
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final seen = <bool>[];
    final sub = container.listen(
      macIncreaseContrastProvider,
      (_, next) => next.whenData(seen.add),
      fireImmediately: true,
    );
    addTearDown(sub.close);
    for (var i = 0; i < 20 && seen.isEmpty; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    expect(seen, [false]);
    expect(asked, isNot(contains('contrast')));
  });
}
