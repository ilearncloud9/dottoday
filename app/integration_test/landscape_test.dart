// H1 on a real phone (ED-168, M21.3): turned sideways, Today keeps the
// phone layout and its bar, and turned back it is as it was. The test
// turns the screen itself; the runner takes the shots it asks for.
// Run: tool/device_tests.sh ios <device> landscape, or flutter drive.
import 'package:dottoday/core/layout/app_layout.dart';
import 'package:dottoday/core/theme/dot_metrics.dart';
import 'package:dottoday/features/timeline/today_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'support/cal_app.dart';

/// Pumps until the window is [landscape] (wider than tall) or not.
Future<void> _until(WidgetTester tester, {required bool landscape}) async {
  final end = DateTime.now().add(const Duration(seconds: 10));
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 200));
    final size = tester.view.physicalSize;
    if ((size.width > size.height) == landscape) return;
  }
  fail('the screen did not turn (landscape: $landscape)');
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('sideways, Today keeps the phone layout (H1)', (tester) async {
    await startApp(tester);
    final today = find.byType(TodayScreen);
    debugPrint('DEVICE_SHOT portrait_today');
    await tester.pump(const Duration(seconds: 2));

    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
    ]);
    await _until(tester, landscape: true);
    await tester.pump(const Duration(seconds: 1));
    final context = tester.element(today);
    expect(AppLayout.isShort(context), isTrue, reason: 'under 480 tall');
    expect(AppLayout.classOf(context), WidthClass.compact);
    debugPrint('DEVICE_SHOT landscape_today');
    await tester.pump(const Duration(seconds: 2));

    await SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    await _until(tester, landscape: false);
    expect(AppLayout.isShort(tester.element(today)), isFalse);
    await SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      debugPrint('DEVICE_SHOT portrait_again');
      await tester.pump(const Duration(seconds: 2));
    }
  });
}
