// ED-523 on a real iPhone: the system keyboard goes away on a tap outside
// the field and on a scroll. It types nothing and saves nothing: it focuses
// a field, waits for iOS's keyboard, taps or drags, and waits for it to go.
// The runner takes the shots the test asks for.
// Run: flutter drive --profile on the phone, as tool/device_tests.sh does.
import 'package:dottoday/core/router/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'support/cal_app.dart';

/// Whether iOS's keyboard is up: the view's bottom inset.
bool _keyboardUp(WidgetTester tester) => tester.view.viewInsets.bottom > 0;

bool _editing() =>
    FocusManager.instance.primaryFocus?.context?.widget is EditableText;

Future<void> _until(
  WidgetTester tester,
  bool Function() done,
  String what,
) async {
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 100));
    if (done()) return;
  }
  fail('timed out waiting for: $what');
}

Future<void> _shot(WidgetTester tester, String name) async {
  debugPrint('DEVICE_SHOT $name');
  await tester.pump(const Duration(seconds: 3));
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the keyboard closes on a tap outside and a scroll (ED-523)', (
    tester,
  ) async {
    // iOS's own keyboard, not the test stand-in.
    if (tester.testTextInput.isRegistered) tester.testTextInput.unregister();
    final c = await startApp(tester);

    // Inbox: a tap on the summary line under the title.
    await go(tester, c, AppRoutes.inbox);
    await tapOn(tester, find.byType(TextField).first);
    await _until(tester, () => _keyboardUp(tester), 'Inbox keyboard up');
    await _shot(tester, 'inbox_open');
    await tester.tap(find.textContaining('unscheduled'));
    await _until(
      tester,
      () => !_keyboardUp(tester) && !_editing(),
      'Inbox keyboard gone after a tap outside',
    );
    await _shot(tester, 'inbox_closed');

    // Search: a drag on the page.
    await go(tester, c, AppRoutes.search);
    await tapOn(tester, find.byType(TextField).first);
    await _until(tester, () => _keyboardUp(tester), 'Search keyboard up');
    await tester.drag(find.text('Past days'), const Offset(0, -150));
    await _until(
      tester,
      () => !_keyboardUp(tester) && !_editing(),
      'Search keyboard gone after a scroll',
    );
    await _shot(tester, 'search_scrolled');

    // Create task's notes, multi-line: a tap on the Notes label.
    await goToday(tester, c);
    await tapOn(tester, find.textContaining('add here'));
    final notes = find.text('Add notes, links or phone numbers…');
    await waitFor(tester, notes);
    // The title takes the keyboard first; let it go before the notes.
    await tester.tap(find.textContaining('Type a time too'));
    await settle(tester);
    await tapOn(tester, notes);
    await _until(tester, () => _keyboardUp(tester), 'notes keyboard up');
    await _shot(tester, 'notes_open');
    await tester.tap(find.text('Notes'));
    await _until(
      tester,
      () => !_keyboardUp(tester) && !_editing(),
      'notes keyboard gone after a tap outside',
    );
    await _shot(tester, 'notes_closed');
    // Nothing typed: Cancel closes without asking or saving.
    await tapOn(tester, find.text('Cancel'));
  });
}
