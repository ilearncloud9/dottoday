import 'package:dottoday/app_menu.dart';
import 'package:dottoday/core/router/app_routes.dart';
import 'package:dottoday/core/shortcuts/app_shortcuts.dart';
import 'package:dottoday/data/trash/trash_providers.dart';
import 'package:dottoday/domain/writes/write_batch.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:timezone/data/latest.dart' as tz_data;

import 'support/test_app.dart';
import 'support/timeline_fakes.dart';

/// Every menu item the app sent to macOS, by label (first match wins:
/// "Today" is in View, with ⌘1, and in Go).
Map<String, Map<String, Object?>> _flatten(
  List<Object?> items, [
  Map<String, Map<String, Object?>>? into,
]) {
  final out = into ?? {};
  for (final raw in items.cast<Map<Object?, Object?>>()) {
    if (raw['label'] case final String label) {
      out.putIfAbsent(label, () => raw.cast<String, Object?>());
    }
    _flatten((raw['children'] as List<Object?>?) ?? const [], out);
  }
  return out;
}

final _mac = TargetPlatformVariant.only(TargetPlatform.macOS);

void main() {
  setUpAll(tz_data.initializeTimeZones);

  late List<Object?> sent;
  late Map<AppCommand, int> calls;
  late FakeUndoService undo;
  late FakeOccurrenceRepository repo;

  Future<void> pump(
    WidgetTester tester, {
    Widget child = const SizedBox(),
  }) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.menu,
      (call) async {
        if (call.method == 'Menu.setMenus') {
          sent =
              (call.arguments as Map<Object?, Object?>)['0']! as List<Object?>;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.menu,
        null,
      ),
    );
    calls = {};
    repo = FakeOccurrenceRepository(demoDayRows(DateTime(2026, 10, 21)));
    undo = FakeUndoService(repo);
    final router = GoRouter(
      initialLocation: AppRoutes.inbox,
      routes: [
        for (final path in [
          AppRoutes.today,
          AppRoutes.inbox,
          AppRoutes.settings,
        ])
          GoRoute(path: path, builder: (_, _) => Text(path)),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [undoServiceProvider.overrideWithValue(undo)],
        child: testApp(
          Builder(
            builder: (context) => AppMenuBar(
              router: router,
              handlers: {
                for (final c in AppCommand.values)
                  c: () => calls[c] = (calls[c] ?? 0) + 1,
              },
              child: child,
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  Future<void> select(WidgetTester tester, String label) async {
    final id = _flatten(sent)[label]!['id'];
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      SystemChannels.menu.name,
      SystemChannels.menu.codec.encodeMethodCall(
        MethodCall('Menu.selectedCallback', id),
      ),
      (_) {},
    );
    await tester.pump();
  }

  testWidgets('File, Edit, View, Go, Day and Window carry the commands', (
    tester,
  ) async {
    await pump(tester);
    final items = _flatten(sent);
    expect(sent.cast<Map<Object?, Object?>>().map((m) => m['label']), [
      'Dottoday',
      'File',
      'Edit',
      'View',
      'Go',
      'Day',
      'Window',
    ]);
    // The Day menu (ED-093): Time · Plan · Day · Layout, Need More Time ▸.
    for (final label in [
      'Need More Time',
      '+5 min',
      'Then Shift the Rest',
      'Shift the Rest From Here…',
      'Rebalance…',
      'Drop a Routine…',
      'Pick Today\'s One Thing…',
      'This Week',
      'Plan / Reality',
    ]) {
      expect(items, contains(label), reason: label);
    }
    // ⌘N, ⌘1–4, ⌘/ and ⌘, are native key equivalents …
    for (final label in ['New Task', 'Today', 'Inbox', 'Week', 'Month']) {
      expect(
        items[label],
        containsPair('shortcutModifiers', isNonZero),
        reason: label,
      );
    }
    // … but keys a text field needs are not.
    for (final label in [
      'Undo',
      'Redo',
      'Cut',
      'Copy',
      'Paste',
      'Select All',
      'Delete',
      'Previous Day',
      'Next Day',
    ]) {
      expect(
        items[label]!.containsKey('shortcutTrigger'),
        isFalse,
        reason: label,
      );
    }
  }, variant: _mac);

  testWidgets('a menu item runs the same handler as its key', (tester) async {
    await pump(tester);
    await select(tester, 'New Task');
    await select(tester, 'Week');
    expect(calls, {AppCommand.quickAdd: 1, AppCommand.goWeek: 1});
  }, variant: _mac);

  testWidgets('the keyboard scheme\'s commands carry their keys '
      '(ED-095)', (tester) async {
    await pump(tester);
    final items = _flatten(sent);
    // label: (key id, shift)
    final keys = {
      'New Brain Dump…': (LogicalKeyboardKey.keyN, true),
      'Paste as Tasks': (LogicalKeyboardKey.keyV, true),
      'Copy Day as Text': (LogicalKeyboardKey.keyC, true),
      'Show Less': (LogicalKeyboardKey.keyL, true),
      'Back': (LogicalKeyboardKey.bracketLeft, false),
      'Search': (LogicalKeyboardKey.keyF, false),
    };
    for (final MapEntry(key: label, value: (key, shift)) in keys.entries) {
      final item = items[label];
      expect(item, isNotNull, reason: label);
      expect(item!['shortcutTrigger'], key.keyId, reason: label);
      // Command is 1 << 0 and Shift 1 << 1 in the menu channel's flags.
      final mods = item['shortcutModifiers']! as int;
      expect(mods & (1 << 0), isNonZero, reason: label);
      expect(mods & (1 << 1) != 0, shift, reason: label);
    }
    await select(tester, 'Back');
    await select(tester, 'Show Less');
    expect(calls, {AppCommand.back: 1, AppCommand.toggleLayout: 1});
  }, variant: _mac);

  testWidgets('Edit › Undo reverts the last undoable change', (tester) async {
    await pump(tester);
    final gym = repo.rows.firstWhere((o) => o.title == 'Gym');
    await undo.applyUndoable(
      WriteBatch(
        userId: gym.userId,
        occurrences: [gym.copyWith(title: 'X')],
      ),
    );
    await select(tester, 'Undo');
    await tester.pumpAndSettle();
    expect(repo.rows.firstWhere((o) => o.id == gym.id).title, 'Gym');
  }, variant: _mac);

  // M8.6b: Redo and Delete beside Undo, in that order.
  testWidgets('Edit lists Undo, Redo, Cut, Copy, Paste, Select All and '
      'Delete (ED-507)', (tester) async {
    await pump(tester);
    final edit = sent.cast<Map<Object?, Object?>>().firstWhere(
      (m) => m['label'] == 'Edit',
    );
    expect(
      _flatten(edit['children']! as List<Object?>).keys,
      containsAllInOrder([
        'Undo',
        'Redo',
        'Cut',
        'Copy',
        'Paste',
        'Select All',
        'Delete',
      ]),
    );
  }, variant: _mac);

  testWidgets('Edit › Redo makes the undone change again', (tester) async {
    await pump(tester);
    final gym = repo.rows.firstWhere((o) => o.title == 'Gym');
    await undo.applyUndoable(
      WriteBatch(
        userId: gym.userId,
        occurrences: [gym.copyWith(title: 'X')],
      ),
    );
    String title() => repo.rows.firstWhere((o) => o.id == gym.id).title;
    await select(tester, 'Redo');
    expect(title(), 'X', reason: 'nothing undone yet');
    await select(tester, 'Undo');
    expect(title(), 'Gym');
    await select(tester, 'Redo');
    await tester.pumpAndSettle();
    expect(title(), 'X');
  }, variant: _mac);

  testWidgets('Edit › Delete sends Trash to what has focus', (tester) async {
    var trashed = 0;
    await pump(
      tester,
      child: Actions(
        actions: {
          TrashTaskIntent: CallbackAction<TrashTaskIntent>(
            onInvoke: (_) => trashed++,
          ),
        },
        child: const Focus(autofocus: true, child: SizedBox()),
      ),
    );
    await tester.pump();
    await select(tester, 'Delete');
    expect(trashed, 1);
  }, variant: _mac);

  // The menu has no key equivalents for these, and in a field it acts on
  // the field, as native Edit menus do.
  testWidgets('in a text field, Edit acts on the field', (tester) async {
    var trashed = 0;
    final text = TextEditingController(text: 'Gym bag');
    addTearDown(text.dispose);
    await pump(
      tester,
      child: Material(
        child: Actions(
          actions: {
            TrashTaskIntent: CallbackAction<TrashTaskIntent>(
              onInvoke: (_) => trashed++,
            ),
          },
          child: TextField(controller: text, autofocus: true),
        ),
      ),
    );
    final gym = repo.rows.firstWhere((o) => o.title == 'Gym');
    await undo.applyUndoable(
      WriteBatch(
        userId: gym.userId,
        occurrences: [gym.copyWith(title: 'X')],
      ),
    );
    await tester.pump();
    text.selection = const TextSelection.collapsed(offset: 7);
    await select(tester, 'Delete');
    expect((text.text, trashed), ('Gym bag', 0));
    text.selection = const TextSelection(baseOffset: 3, extentOffset: 7);
    await select(tester, 'Delete');
    expect((text.text, trashed), ('Gym', 0));
    await select(tester, 'Undo');
    expect(repo.rows.firstWhere((o) => o.id == gym.id).title, 'X');
    // Select All, then Cut: the field empties (ED-507).
    await select(tester, 'Select All');
    expect(text.selection, const TextSelection(baseOffset: 0, extentOffset: 3));
    await select(tester, 'Cut');
    expect(text.text, isEmpty);
  }, variant: _mac);

  testWidgets('no menu bar off the Mac', (tester) async {
    expect(AppMenuBar.shown, isFalse);
  });
}
