import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/layout/app_layout.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/shared/navigation/dot_rail.dart';
import 'package:dottoday/shared/navigation/dot_sidebar.dart';
import 'package:dottoday/shared/navigation/drag_targets.dart';
import 'package:dottoday/shared/navigation/material_nav_bar.dart';
import 'package:dottoday/shared/navigation/native_bar.dart';
import 'package:dottoday/shared/navigation/pill_tab_bar.dart';
import 'package:dottoday/shared/navigation/tablet_shells.dart';
import 'package:dottoday/shared/navigation/web_bar.dart';
import 'package:flutter/material.dart';

/// One top-level destination (docs/10 §3: the nav set is fixed).
@immutable
final class ShellDestination {
  const ShellDestination({
    required this.glyph,
    required this.label,
    this.expandedOnly = false,
    this.compactOnly = false,
    this.wideOnly = false,
    this.visible = true,
    this.badge,
    this.badgeLabel,
    this.keyCap,
    this.onDropTask,
    this.foot = false,
  });

  /// Sits at the foot of the rail and sidebar, never a tab beside the
  /// places (Settings, ED-238, ED-267).
  final bool foot;

  /// A dragged task let go on this destination (the Inbox: unschedule it,
  /// ADR-0015); null takes no drops.
  final ValueChanged<String>? onDropTask;

  /// [DotGlyphs.today] is drawn as the Today dot (filled when selected).
  final DotGlyph glyph;

  /// Localised label; also the screen-reader name.
  final String label;

  /// Week: on the Mac/web rail only; phones use the strip + month (§4).
  final bool expandedOnly;

  /// On phones only (Minimal's Today: wider, the Now pane's Day column
  /// shows the day, ED-068).
  final bool compactOnly;

  /// From the medium width only (Minimal's Calendar and Search, ED-266).
  final bool wideOnly;

  /// False leaves it out of every bar (minimal layout, docs/14 §3); its
  /// branch is still routable.
  final bool visible;

  /// A count on the icon (the Inbox, docs/02 F3.3); null or 0 shows none.
  final int? badge;

  /// What a screen reader says for the destination with its [badge]
  /// ("Inbox, 3 tasks"); null reads [label].
  final String? badgeLabel;

  /// The web's single key for this place ("/" for Search), drawn at the
  /// row's end in the web's minimal sidebar (E-R2-30, ED-500); null draws
  /// none.
  final String? keyCap;

  /// The screen-reader name: [badgeLabel] while a badge shows.
  String get semanticLabel => (badge ?? 0) > 0 ? badgeLabel ?? label : label;
}

/// The app shell by the window's class (E-R2-1, ED-267), never by device:
/// compact = the phone's bar and add; medium = the iPad's top tabs, or the
/// rail with its drawer; expanded = the sidebar of places, folding to the
/// rail. [DotIdiom] picks the platform's own form within a class.
class DotShell extends StatelessWidget {
  const DotShell({
    required this.destinations,
    required this.selected,
    required this.onSelect,
    required this.body,
    required this.onAdd,
    required this.addLabel,
    this.onTrashTask,
    this.trashLabel = '',
    this.compactBar = true,
    this.addAtEveryWidth = false,
    this.frosted = false,
    this.native,
    this.vibrantSidebar = false,
    this.sidebarWidth = DotSize.sidebar,
    this.order,
    this.workspaceSidebar,
    this.sidebarExtras,
    super.key,
  });

  /// The web's minimal sidebar additions (E-R2-30, ED-500); null draws
  /// the plain list of places.
  final SidebarExtras? sidebarExtras;

  /// Android's floating chrome may be frosted (Android 12+, ED-125).
  final bool frosted;

  /// The iPhone's native row (ED-128 N3); null keeps the Flutter bar.
  final NativeBar? native;

  /// The expanded sidebar shows the Mac's vibrant material through its
  /// tint (ED-130); false paints it solid.
  final bool vibrantSidebar;

  /// The expanded sidebar's width: Full 216, Minimal 200 (ED-207).
  final double sidebarWidth;

  /// The order the places show in, as indexes into [destinations];
  /// null is their own order (Minimal shows Now first, ED-068).
  final List<int>? order;

  /// The expanded width's sidebar when the app supplies its own (the
  /// Workspace's, E-FullA-v2); null draws the list of places.
  final Widget? workspaceSidebar;

  /// False draws no tab bar at compact width, only the floating add button
  /// (minimal layout, docs/14 §4: "One floating Add button").
  final bool compactBar;

  /// The add button on the expanded rail too, which otherwise adds by ⌘N
  /// and the Inbox field (minimal has no Inbox sidebar, docs/14 §3).
  final bool addAtEveryWidth;

  /// A dragged task let go on the Trash target that shows above the add
  /// button while dragging (ADR-0015); null shows none.
  final ValueChanged<String>? onTrashTask;

  /// "Move to Trash".
  final String trashLabel;

  /// All destinations in nav order; each width shows the ones it may.
  final List<ShellDestination> destinations;

  /// Index into [destinations].
  final int selected;
  final ValueChanged<int> onSelect;
  final Widget body;
  final VoidCallback onAdd;

  /// "Add task".
  final String addLabel;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        // The window's class, H1 included: a short window keeps the
        // phone's bar (ED-168).
        final width = AppLayout.classOf(context, width: box.maxWidth);
        // Phones list Settings as their last tab (owner, ED-517; it also
        // opens from the profile, ED-238). The iPad keeps it in its
        // sidebar (`foot`, ED-265), so a narrow iPad window, the phone
        // layout otherwise, still shows four tabs (M21.3: a fifth tab the
        // iPad's + covered).
        final pad = this.native?.kind == NativeBarKind.pad;
        final shown = [
          for (final i in order ?? List.generate(destinations.length, (i) => i))
            if (destinations[i] case final d
                when d.visible &&
                    (width == WidthClass.expanded || !d.expandedOnly) &&
                    (width == WidthClass.compact || !d.compactOnly) &&
                    (width != WidthClass.compact || !d.wideOnly) &&
                    (width != WidthClass.compact || compactBar) &&
                    !(width == WidthClass.compact && pad && d.foot))
              i,
        ];
        final bar = ShellBar(
          items: [for (final i in shown) destinations[i]],
          // A hidden destination (Week at phone width) highlights nothing.
          selected: shown.indexOf(selected),
          onSelect: (k) => onSelect(shown[k]),
          // Mac/web add by ⌘N, the Inbox field and "add here" (§4 renders).
          onAdd: width == WidthClass.expanded && !addAtEveryWidth
              ? null
              : onAdd,
          addLabel: addLabel,
        );
        // Nothing crosses a hinge with a gap: the content keeps to one
        // side of it (ED-334).
        final body = AppLayout.hasHinge(context)
            ? DisplayFeatureSubScreen(child: this.body)
            : this.body;
        // iPadOS draws the iPad's navigation at every width (R2-1).
        final native = this.native;
        if (native != null && native.kind == NativeBarKind.pad) {
          return NativeBarShell(native: native, bar: bar, body: body);
        }
        final shell = switch ((width, DotIdiom.of(context))) {
          // Compact web: its own solid bar (ED-172).
          (WidthClass.compact, _) when webChrome(context) => WebBarShell(
            bar: bar,
            body: body,
          ),
          (WidthClass.compact, DotIdiom.cupertino) when native != null =>
            NativeBarShell(native: native, bar: bar, body: body),
          (WidthClass.compact, DotIdiom.cupertino) => PillTabShell(
            bar: bar,
            body: body,
          ),
          (WidthClass.compact, DotIdiom.material) => MaterialBarShell(
            bar: bar,
            body: body,
            frosted: frosted,
          ),
          // Medium (E-R2-1, ED-267): the iPad's top tabs, the rail with
          // its drawer elsewhere.
          (WidthClass.medium, DotIdiom.cupertino) => TopTabsShell(
            bar: bar,
            body: body,
          ),
          (WidthClass.medium, DotIdiom.material) => DotRailShell(
            bar: bar,
            body: body,
            menu: (
              glyph: DotGlyphs.menu,
              label: context.l10n.navMenu,
              onTap: null,
            ),
            drawer: placesDrawer(context, bar),
          ),
          // Expanded: the sidebar of places, folding to the rail.
          (WidthClass.expanded, _) => SidebarShell(
            bar: bar,
            body: body,
            vibrant: vibrantSidebar,
            width: sidebarWidth,
            sidebar: workspaceSidebar,
            extras: sidebarExtras,
          ),
        };
        final onTrash = onTrashTask;
        if (onTrash == null) return shell;
        // Above the add button on phones (on the web's bar, above its
        // floating Add; E-R2-25 §1); the bottom-end corner on the rail,
        // which has no floating add button.
        final lift = switch (width) {
          WidthClass.compact when webChrome(context) =>
            DotSize.webBar + DotSpace.fabClearance,
          WidthClass.compact => PillTabShell.height + DotSpace.l * 2,
          _ => 0.0,
        };
        return Stack(
          children: [
            shell,
            PositionedDirectional(
              end: DotSpace.l,
              bottom: MediaQuery.paddingOf(context).bottom + lift + DotSpace.l,
              child: TrashDropZone(onTrash: onTrash, label: trashLabel),
            ),
          ],
        );
      },
    );
  }
}

/// What every shell variant draws: the visible destinations and the add
/// action (null on the Mac/web rail).
@immutable
final class ShellBar {
  const ShellBar({
    required this.items,
    required this.selected,
    required this.onSelect,
    required this.onAdd,
    required this.addLabel,
  });

  final List<ShellDestination> items;

  /// Index into [items], or -1 when the current page has no entry here.
  final int selected;
  final ValueChanged<int> onSelect;
  final VoidCallback? onAdd;
  final String addLabel;
}

/// Bottom inset so the end of a scrolled page clears floating chrome,
/// applied through `MediaQuery` padding, which scroll views honour.
class ChromeClearance extends StatelessWidget {
  const ChromeClearance({required this.bottom, required this.child, super.key});

  final double bottom;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    return MediaQuery(
      data: mq.copyWith(
        padding: mq.padding.copyWith(bottom: mq.padding.bottom + bottom),
      ),
      child: child,
    );
  }
}

/// The nav icon for [destination]: the Today dot, or its glyph.
class ShellIcon extends StatelessWidget {
  const ShellIcon({
    required this.destination,
    required this.active,
    required this.color,
    this.badge = true,
    super.key,
  });

  final ShellDestination destination;
  final bool active;
  final Color color;

  /// The count on the icon; false where the row shows it at its end.
  final bool badge;

  /// More than this reads "99+": a count, not an inventory.
  static const _maxBadge = 99;

  @override
  Widget build(BuildContext context) {
    final count = badge ? destination.badge ?? 0 : 0;
    var icon = _icon();
    if (destination.onDropTask case final onDrop?) {
      icon = TaskDropTab(onDropTask: onDrop, child: icon);
    }
    if (count <= 0) return icon;
    final t = DotTheme.of(context);
    // Accent, never red: a count of loose tasks is not an alarm (§11
    // no-shame). The tab's own label carries it for screen readers.
    return Badge.count(
      count: count,
      maxCount: _maxBadge,
      backgroundColor: t.colors.accent,
      textColor: t.colors.onAccent,
      textStyle: t.styles.tabLabelActive,
      child: icon,
    );
  }

  /// Bold, and solid where the shape allows (ADR-0015, after Structured's
  /// tab bar): the Inbox tray and the Settings gear are filled, the others
  /// drawn at the bold stroke; Today is a solid dot (§1 "the Today tab icon
  /// is a dot"), larger when selected.
  Widget _icon() {
    final glyph = destination.glyph;
    if (glyph == DotGlyphs.today) {
      final size = active ? DotSize.tabDotActive : DotSize.tabDot;
      return SizedBox.square(
        dimension: DotSize.navIcon,
        child: Center(
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
          ),
        ),
      );
    }
    final solid = glyph == DotGlyphs.inbox || glyph == DotGlyphs.settings;
    return DotIcon(
      glyph == DotGlyphs.inbox ? DotGlyphs.inboxSolid : glyph,
      color: color,
      bold: true,
      filled: solid,
    );
  }
}
