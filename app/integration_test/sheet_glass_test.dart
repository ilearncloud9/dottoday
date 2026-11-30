// ED-513 on a real iPhone: the pull-up sheet floats on iOS's own glass,
// and the page behind it shows through (the simulator's glass cannot see
// Flutter's content, so this is a device check). The runner takes the
// shots the test asks for.
// Run: flutter drive on the phone, as tool/device_tests.sh does.
import 'package:dottoday/core/router/app_routes.dart';
import 'package:dottoday/data/layout/native_sheet_glass.dart';
import 'package:dottoday/shared/sheets/sheet_glass.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'support/cal_app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Edit palette floats on the native glass (ED-513)', (
    tester,
  ) async {
    final c = await startApp(tester);
    await go(tester, c, AppRoutes.settingsPage(SettingsPage.appearance));
    for (final theme in ['Light', 'Dark']) {
      await tapOn(tester, find.text(theme));
      await tapOn(tester, find.text('Edit palette'));
      await waitFor(tester, find.byType(SheetGlass));
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        expect(await c.read(nativeSheetGlassProvider.future), isTrue);
        expect(find.byType(UiKitView), findsOneWidget);
      }
      await tester.pump(const Duration(seconds: 1));
      debugPrint('DEVICE_SHOT palette_${theme.toLowerCase()}');
      await tester.pump(const Duration(seconds: 3));
      await tester.tap(find.text('Done'));
      await settle(tester);
    }
    await tapOn(tester, find.text('Auto'));
  });
}
