import 'dart:async';

import 'package:dottoday/app_shell.dart';
import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/shared/navigation/dot_shell.dart';
import 'package:dottoday/shared/navigation/native_bar.dart';
import 'package:dottoday/shared/navigation/pill_tab_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/test_app.dart';

/// The native row as the shell sees it, recording what it was told.
final class _FakeBar implements NativeBar {
  _FakeBar([this.kind = NativeBarKind.phone]);

  @override
  final NativeBarKind kind;

  final configured = <ShellBar>[];
  final visible = <bool>[];
  final hidden = <bool>[];
  var removed = false;
  final _events = StreamController<NativeBarEvent>.broadcast();

  void tap(NativeBarEvent event) => _events.add(event);

  @override
  Future<void> configure(ShellBar bar, NativeBarTint tint) async {
    configured.add(bar);
    tints.add(tint);
  }

  final tints = <NativeBarTint>[];

  @override
  Future<void> setVisible({required bool visible}) async =>
      this.visible.add(visible);

  @override
  Future<void> setHidden({required bool hidden}) async =>
      this.hidden.add(hidden);

  @override
  Future<void> remove() async => removed = true;

  @override
  Stream<NativeBarEvent> get events => _events.stream;
}

Widget _shell(
  NativeBar? native, {
  ValueChanged<int>? onSelect,
  VoidCallback? onAdd,
}) => testApp(
  Builder(
    builder: (context) => DotShell(
      destinations: shellDestinations(context.l10n, inbox: 2),
      selected: 0,
      onSelect: onSelect ?? (_) {},
      onAdd: onAdd ?? () {},
      addLabel: context.l10n.quickAddTooltip,
      native: native,
      body: Builder(
        builder: (context) => Center(
          child: TextButton(
            onPressed: () => unawaited(
              showDialog<void>(
                context: context,
                builder: (_) => const AlertDialog(),
              ),
            ),
            child: const Text('dialog'), // l10n-ignore: test fixture
          ),
        ),
      ),
    ),
  ),
);

Future<void> _phone(WidgetTester tester) async {
  tester.view
    ..physicalSize = const Size(402, 874)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('iPhone with the native row: it shows the places, the '
      'selection, the badge and the + name (ED-128 N3)', (tester) async {
    await _phone(tester);
    final bar = _FakeBar();
    await tester.pumpWidget(_shell(bar));
    await tester.pump();
    expect(find.byType(NativeBarShell), findsOneWidget);
    expect(find.byType(PillTabShell), findsNothing);
    final shown = bar.configured.last;
    // Settings takes Search's tab on phones (ED-518); Search opens
    // from Today's top row.
    expect(
      [for (final d in shown.items) d.label],
      ['Today', 'Inbox', 'Calendar', 'Settings'],
    );
    expect(shown.selected, 0);
    expect(shown.items[1].badge, 2);
    expect(shown.addLabel, 'Add a task');
    // The selected tab and the + in the theme's colour (ED-516).
    final c = DotTheme.of(tester.element(find.byType(NativeBarShell))).colors;
    expect(bar.tints.last.selected, c.accentText);
    expect(bar.tints.last.accent, c.accent);
    expect(bar.tints.last.onAccent, c.onAccent);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('taps on the native row reach the shell', (tester) async {
    await _phone(tester);
    final bar = _FakeBar();
    final picked = <int>[];
    var adds = 0;
    await tester.pumpWidget(
      _shell(bar, onSelect: picked.add, onAdd: () => adds++),
    );
    bar
      ..tap(const NativeBarSelect(1))
      ..tap(const NativeBarAdd());
    await tester.pump();
    expect(picked, [1]);
    expect(adds, 1);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('the row hides while a dialog is open, and comes back', (
    tester,
  ) async {
    await _phone(tester);
    final bar = _FakeBar();
    await tester.pumpWidget(
      MaterialApp(
        theme: DotTheme.light(),
        navigatorObservers: [NativeBarObserver()],
        home: Builder(
          builder: (context) => DotShell(
            destinations: shellDestinations(context.l10n, inbox: 0),
            selected: 0,
            onSelect: (_) {},
            onAdd: () {},
            addLabel: context.l10n.quickAddTooltip,
            native: bar,
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => unawaited(
                  showDialog<void>(
                    context: context,
                    builder: (_) => const AlertDialog(),
                  ),
                ),
                child: const Text('dialog'), // l10n-ignore: test fixture
              ),
            ),
          ),
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
    await tester.tap(find.text('dialog'));
    await tester.pumpAndSettle();
    expect(bar.visible.last, isFalse);
    Navigator.of(tester.element(find.byType(AlertDialog))).pop();
    await tester.pumpAndSettle();
    expect(bar.visible.last, isTrue);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets("the row hides under iOS's card sheet too (M20.3)", (
    tester,
  ) async {
    await _phone(tester);
    final bar = _FakeBar();
    await tester.pumpWidget(
      MaterialApp(
        theme: DotTheme.light(),
        navigatorObservers: [NativeBarObserver()],
        home: Builder(
          builder: (context) => DotShell(
            destinations: shellDestinations(context.l10n, inbox: 0),
            selected: 0,
            onSelect: (_) {},
            onAdd: () {},
            addLabel: context.l10n.quickAddTooltip,
            native: bar,
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => unawaited(
                  showCupertinoSheet<void>(
                    context: context,
                    scrollableBuilder: (_, _) => const SizedBox.expand(),
                  ),
                ),
                child: const Text('sheet'), // l10n-ignore: test fixture
              ),
            ),
          ),
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
    await tester.tap(find.text('sheet'));
    await tester.pumpAndSettle();
    expect(bar.visible.last, isFalse);
    Navigator.of(tester.element(find.byType(SizedBox).last)).pop();
    await tester.pumpAndSettle();
    expect(bar.visible.last, isTrue);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('without the native row the iPhone keeps the Flutter bar', (
    tester,
  ) async {
    await _phone(tester);
    await tester.pumpWidget(_shell(null));
    expect(find.byType(PillTabShell), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('iPad with native tabs: iPadOS draws the navigation at every '
      'width; Flutter draws only the content (R2-1)', (tester) async {
    for (final size in [const Size(1180, 820), const Size(820, 1180)]) {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final bar = _FakeBar(NativeBarKind.pad);
      await tester.pumpWidget(_shell(bar));
      await tester.pump();
      expect(find.byType(NativeBarShell), findsOneWidget);
      expect(find.text('Today'), findsNothing);
      expect(bar.configured, isNotEmpty);
    }
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  // M21.3 (Stage Manager): a window under 600 is the phone layout
  // (ED-171, ED-518); iPadOS keeps Settings in its sidebar (`foot`).
  testWidgets('iPad, a narrow window: the phone places, Settings at the foot', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(400, 900)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final bar = _FakeBar(NativeBarKind.pad);
    await tester.pumpWidget(_shell(bar));
    await tester.pump();
    final labels = [for (final d in bar.configured.last.items) d.label];
    expect(labels, ['Today', 'Inbox', 'Calendar', 'Settings']);
    expect(bar.configured.last.items.last.foot, isTrue);
    tester.view.physicalSize = const Size(820, 1180);
    await tester.pump();
    await tester.pump();
    expect(bar.configured.last.items.last.label, 'Settings');
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('iPad: the tabs and sidebar hide while a whole-window screen '
      'is up (Focus, ED-285), and come back', (tester) async {
    tester.view
      ..physicalSize = const Size(1180, 820)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final bar = _FakeBar(NativeBarKind.pad);
    await tester.pumpWidget(_shell(bar));
    NativeBarObserver.wholeWindow.value++;
    await tester.pump();
    expect(bar.hidden.last, isTrue);
    NativeBarObserver.wholeWindow.value--;
    await tester.pump();
    expect(bar.hidden.last, isFalse);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  // Box 276 (M21): a dim drawn inside a page (onboarding's card, the
  // floating task panel) blocks the native navigation, even when it was
  // raised before the native bar was first configured.
  testWidgets('iPad: a NativeBarCover up before the bar exists still blocks '
      'it, and lets go when it leaves', (tester) async {
    tester.view
      ..physicalSize = const Size(1180, 820)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final bar = _FakeBar(NativeBarKind.pad);
    final cover = ValueNotifier(true);
    addTearDown(cover.dispose);
    await tester.pumpWidget(
      Stack(
        textDirection: TextDirection.ltr,
        children: [
          _shell(bar),
          ValueListenableBuilder(
            valueListenable: cover,
            builder: (_, on, _) =>
                on ? const NativeBarCover(child: SizedBox()) : const SizedBox(),
          ),
        ],
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(bar.visible, isNotEmpty);
    expect(bar.visible.last, isFalse);
    cover.value = false;
    await tester.pump();
    await tester.pump();
    expect(bar.visible.last, isTrue);
    expect(NativeBarObserver.popups.value, 0);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
}
