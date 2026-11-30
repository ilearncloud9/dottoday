// ED-513 on a real iPhone: the pull-up sheet floats on iOS's own glass,
// and the page behind it shows through (the simulator's glass cannot see
// Flutter's content, so this is a device check). It only looks: it opens
// two sheets in the phone's own theme and closes them, changing nothing.
// The runner takes the shots the test asks for.
// Run: flutter drive --profile on the phone, as tool/device_tests.sh does.
import 'package:dottoday/core/router/app_routes.dart';
import 'package:dottoday/data/layout/native_sheet_glass.dart';
import 'package:dottoday/features/timeline/today_screen.dart';
import 'package:dottoday/shared/sheets/sheet_glass.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'support/cal_app.dart';

Future<void> _shot(WidgetTester tester, String name) async {
  await waitFor(tester, find.byType(SheetGlass));
  await tester.pump(const Duration(seconds: 1));
  debugPrint('DEVICE_SHOT $name');
  await tester.pump(const Duration(seconds: 4));
}

Future<void> _close(WidgetTester tester) async {
  tester
      .state<NavigatorState>(find.byType(Navigator).first)
      .popUntil((route) => route.isFirst);
  await settle(tester);
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('pull-up sheets float on the native glass (ED-513)', (
    tester,
  ) async {
    final c = await startApp(tester);
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      expect(await c.read(nativeSheetGlassProvider.future), isTrue);
    }

    // Edit palette over Appearance: the Theme and App colour cards behind.
    await go(tester, c, AppRoutes.settingsPage(SettingsPage.appearance));
    await tapOn(tester, find.text('Edit palette'));
    await _shot(tester, 'palette');
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      expect(find.byType(UiKitView), findsOneWidget);
    }
    await _close(tester);

    // The first task's sheet over Today: the timeline behind.
    await goToday(tester, c);
    await waitFor(tester, find.byType(TodayScreen));
    await tapOn(tester, find.text('Deep work'));
    await _shot(tester, 'task');
    await _close(tester);
  });
}
