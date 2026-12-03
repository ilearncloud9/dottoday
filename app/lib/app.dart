import 'dart:async';

import 'package:dottoday/app_add_modes.dart';
import 'package:dottoday/app_commands.dart';
import 'package:dottoday/app_lifecycle.dart';
import 'package:dottoday/app_menu.dart';
import 'package:dottoday/app_openers.dart';
import 'package:dottoday/app_search_or_run.dart';
import 'package:dottoday/app_shortcut_groups.dart';
import 'package:dottoday/app_task_links.dart';
import 'package:dottoday/core/editing/add_modes.dart';
import 'package:dottoday/core/editing/focus_task.dart';
import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/router/app_routes.dart';
import 'package:dottoday/core/router/router_provider.dart';
import 'package:dottoday/core/shortcuts/app_shortcuts.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/data/layout/layout_providers.dart';
import 'package:dottoday/data/layout/reduce_transparency.dart';
import 'package:dottoday/data/live_activity/live_activity_dismissed.dart';
import 'package:dottoday/data/live_activity/web_live_dot.dart';
import 'package:dottoday/data/live_activity/web_live_dot_providers.dart';
import 'package:dottoday/data/notifications/reminder_refusal.dart';
import 'package:dottoday/data/profile/profile_providers.dart';
import 'package:dottoday/data/profile/settings_actions.dart';
import 'package:dottoday/data/pwa/first_paint_theme.dart';
import 'package:dottoday/data/pwa/tab_live_dot.dart';
import 'package:dottoday/data/repositories/repository_providers.dart';
import 'package:dottoday/domain/entities/enums.dart';
import 'package:dottoday/domain/layout/feature_id.dart';
import 'package:dottoday/domain/layout/layout_policy.dart';
import 'package:dottoday/features/auth/account_gate_view.dart';
import 'package:dottoday/features/inbox/schedule_from_anywhere.dart';
import 'package:dottoday/features/lock/lock_gate.dart';
import 'package:dottoday/features/notifications/reminder_refusal_snack.dart';
import 'package:dottoday/features/onboarding/onboarding_gate.dart';
import 'package:dottoday/features/recovery/database_recovery.dart';
import 'package:dottoday/features/sync_status/sync_sheet.dart';
import 'package:dottoday/features/task_editor/add/add_flow_sheet.dart';
import 'package:dottoday/features/task_editor/breakdown/breakdown_flow.dart';
import 'package:dottoday/features/timeline/workspace/plan_panel_state.dart';
import 'package:dottoday/shared/dot/solid_chrome.dart';
import 'package:dottoday/shared/haptics/app_haptics.dart';
import 'package:dottoday/shared/layout/layout_switch.dart';
import 'package:dottoday/shared/navigation/mac_window_chrome.dart';
import 'package:dottoday/shared/sheets/shortcut_sheet.dart';
import 'package:dottoday/shared/text/keyboard_dismiss.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Root widget: theme, router, localisation and app-wide shortcuts.
class DottodayApp extends ConsumerWidget {
  const DottodayApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    // Settings › Look and Language apply at once (03 §3.7).
    final profile = ref.watch(currentProfileProvider).value;
    final settings = profile?.settings;
    final accent = DotAccent.fromKey(settings?.accent);
    // A custom App colour (ED-221) wins over the named accent beside it.
    final custom = switch (profile?.accentHex) {
      final hex? => parseHex(hex),
      null => null,
    };
    // The browser tab follows the live dot (M9.7): title here, favicon and
    // badge by the listener.
    final tab = kIsWeb ? ref.watch(webLiveDotStateProvider) : WebLiveDot.none;
    if (kIsWeb) {
      ref.listen(webLiveDotStateProvider, (_, d) => applyTabLiveDot(d));
      // The next page load paints in this theme from its first frame.
      ref.listen(
        currentProfileProvider.select((p) => p.value?.settings.theme),
        (_, theme) => rememberFirstPaintTheme(theme),
      );
    }
    // Start focus from a control, tile or Siri (M10.5).
    // The Live Activity's dismissal event (iOS, M16): the handler lives in
    // the provider, which this keeps alive from launch.
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      ref.listen(liveActivityDismissedProvider, (_, _) {});
    }
    ref.listen(focusRequestProvider, (_, r) {
      if (r != null) _openFocus(router, r.id);
    });
    // A reminder action refused while an account was being deleted (CR-160
    // §4): the generic "couldn't save", never a silent success; an open
    // D1 dialog says it itself.
    ref.listen(reminderRefusalProvider, (_, r) {
      if (r == null) return;
      showReminderRefusal(
        ref,
        router.routerDelegate.navigatorKey.currentState?.overlay?.context,
        r,
      );
    });
    // ⌘1–4 name Minimal's places in Minimal (ED-095).
    final minimalNav = watchSimplified(ref, FeatureId.navigation);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => tab.title ?? context.l10n.appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: appLocale(profile?.locale),
      theme: custom == null
          ? DotTheme.light(accent)
          : DotTheme.custom(Brightness.light, custom),
      darkTheme: custom == null
          ? DotTheme.dark(accent)
          : DotTheme.custom(Brightness.dark, custom),
      themeMode: switch (settings?.theme) {
        ThemePreference.light => ThemeMode.light,
        ThemePreference.dark => ThemeMode.dark,
        ThemePreference.system || null => ThemeMode.system,
      },
      routerConfig: router,
      // Above all routes so shortcuts work wherever focus is (M0.13).
      builder: (context, child) {
        final open = AppOpeners(router);
        late final Map<AppCommand, VoidCallback> handlers;
        handlers = appCommandHandlers(
          router,
          minimal: minimalNav,
          onQuickAdd: () => openQuickAdd(router),
          onBrainDump: open.brainDump,
          onPasteAsTasks: open.pasteAsTasks,
          onToday: () => open.today(() => router.go(AppRoutes.today)),
          onToggleLayout: open.toggleLayout,
          onShortcuts: () => _shortcuts(router),
          // ⌥⌘P (ED-184): the person shows or hides the Plan panel.
          onTogglePlanPanel: () => unawaited(togglePlanPanelHidden(ref)),
          onToggleInspector: () => toggleSidePanel(ref, minimal: minimalNav),
          onSearchOrRun: () =>
              openSearchOrRun(router, ref, handlers, minimal: minimalNav),
        );
        // The Mac window takes the app's theme (ED-176); a view's
        // `?task=` opens the task over it (ED-097).
        // Reduce Transparency, which Flutter does not report (ED-248 C).
        return _StatusBar(
          // Tap outside or scroll closes the keyboard everywhere (ED-523).
          child: KeyboardDismiss(
            // Increase Contrast on the Mac, which Flutter doesn't report
            // there (ED-536).
            child: IncreaseContrastScope(
              on: ref.watch(macIncreaseContrastProvider).value ?? false,
              child: ReduceTransparencyScope(
                on: ref.watch(reduceTransparencyProvider).value ?? false,
                child: withAddModes(
                  MacWindowChrome(
                    // Above every route, so a plain widget asks AppHaptics (docs/12 §2.6).
                    child: LayoutSwitchGuard(
                      child: HapticsScope(
                        enabled: settings?.inAppHapticsEnabled ?? true,
                        child: AppLifecycleScope(
                          // The Mac menu bar (M5.5) runs the same handlers as the keys.
                          child: AppMenuBar(
                            router: router,
                            handlers: handlers,
                            child: AppCommandScope(
                              handlers: handlers,
                              singleKeys: settings?.webSingleKeys ?? true,
                              // The tablets' + menus (E-R2-3): Add on a tab.
                              onAddMode: (mode) =>
                                  openQuickAdd(router, mode: mode),
                              child: UndoKeys(
                                child: Actions(
                                  actions: _intents(router),
                                  // An unreadable database replaces every screen (M3f.9).
                                  child: DatabaseGate(
                                    // The optional app lock over everything else (M5.8).
                                    child: LockGate(
                                      // After a change of owner: signed out, guest work,
                                      // settings, an unfinished removal (CR-160).
                                      child: AccountGateView(
                                        // First run on this device (M4).
                                        child: OnboardingGate(
                                          child: TaskLinkHost(
                                            router: router,
                                            child:
                                                child ??
                                                const SizedBox.shrink(),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// The status bar's text follows the theme under every route: dark on the
/// light ground, light on the dark. iOS's card sheet marks it light while
/// it is open; without a style of the app's own nothing put it back after
/// (M21: white on cream once Create task closed). Status bar fields only,
/// so Android's navigation bar keeps its own.
class _StatusBar extends StatelessWidget {
  const _StatusBar({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: dark ? Brightness.dark : Brightness.light,
        statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
      ),
      child: child,
    );
  }
}

/// What the root does for features' intents (no feature imports another).
Map<Type, Action<Intent>> _intents(GoRouter router) => {
  AddTaskIntent: CallbackAction<AddTaskIntent>(
    onInvoke: (i) => openQuickAdd(router, startUtc: i.startUtc, day: i.day),
  ),
  ScheduleTaskIntent: CallbackAction<ScheduleTaskIntent>(
    onInvoke: (i) => _schedule(router, i.occurrenceId),
  ),
  ShowSyncIntent: CallbackAction<ShowSyncIntent>(
    onInvoke: (i) => _sync(router, i.anchor),
  ),
  BreakDownIntent: CallbackAction<BreakDownIntent>(
    onInvoke: (i) => unawaited(_breakDown(router, i.occurrenceId)),
  ),
};

/// Focus on [id] from the root overlay; at a cold start the navigator may
/// not be up yet, so once more after the first frame.
void _openFocus(GoRouter router, String id, {bool retry = true}) {
  final context =
      router.routerDelegate.navigatorKey.currentState?.overlay?.context;
  if (context != null) return openFocus(context, id);
  if (!retry) return;
  WidgetsBinding.instance.addPostFrameCallback(
    (_) => _openFocus(router, id, retry: false),
  );
}

/// Break it down for a saved task (M10.4), on the root overlay so the
/// proposal opens above any sheet.
Future<void> _breakDown(GoRouter router, String id) async {
  final context =
      router.routerDelegate.navigatorKey.currentState?.overlay?.context;
  if (context == null) return;
  final c = ProviderScope.containerOf(context, listen: false);
  final profile = await readProfile(c);
  final task = await c
      .read(occurrenceRepositoryProvider)
      .findById(profile.id, id);
  if (task == null || task.deletedAt != null || !context.mounted) return;
  await breakDown(context, BreakdownTarget.task(task));
}

/// The app's language for a stored `profiles.locale`: a supported one,
/// else the device's (null).
Locale? appLocale(String? code) {
  if (code == null) return null;
  final match = AppLocalizations.supportedLocales.where(
    (l) => l.languageCode == code,
  );
  return match.firstOrNull;
}

/// Add from anywhere (the add button and ⌘N share this, docs/02 F2), on
/// its [mode]'s tab (the tablets' + menus, E-R2-3). The
/// root navigator's overlay sits below `MaterialApp`, so the sheet gets
/// theme, l10n and the root `ScaffoldMessenger`. [startUtc] / [day]
/// prefill the time or the day (an "add here" gap, "Add to this day").
void openQuickAdd(
  GoRouter router, {
  DateTime? startUtc,
  DateTime? day,
  AddMode mode = AddMode.task,
}) {
  final context =
      router.routerDelegate.navigatorKey.currentState?.overlay?.context;
  if (context == null) return;
  unawaited(showAddFlow(context, startUtc: startUtc, day: day, mode: mode));
}

/// ⌘/: every binding, on the root overlay (M3e.6).
void _shortcuts(GoRouter router) {
  final context =
      router.routerDelegate.navigatorKey.currentState?.overlay?.context;
  if (context == null) return;
  final policy = ProviderScope.containerOf(context).read(layoutPolicyProvider);
  final minimal =
      policy.visibility(FeatureId.navigation) == FeatureVisibility.simplified;
  unawaited(
    showShortcutSheet(
      context,
      appShortcutGroups(context.l10n, minimal: minimal),
    ),
  );
}

/// Search's "+ Schedule": the Inbox flow on the root overlay.
void _schedule(GoRouter router, String id) {
  final context =
      router.routerDelegate.navigatorKey.currentState?.overlay?.context;
  if (context == null) return;
  unawaited(scheduleFromAnywhere(context, id));
}

/// Settings › Sync: the Sync sheet on the root overlay (M3f.8); from the
/// sidebar line, a popover pointing at it (E-G4-7 B5).
void _sync(GoRouter router, Rect? anchor) {
  final context =
      router.routerDelegate.navigatorKey.currentState?.overlay?.context;
  if (context == null) return;
  unawaited(
    anchor == null ? showSyncSheet(context) : showSyncPopover(context, anchor),
  );
}
