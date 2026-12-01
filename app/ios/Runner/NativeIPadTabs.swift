import Flutter
import UIKit

/// The iPad's native navigation (ED-171, R2-1 ED-267, iPadOS 18+): a
/// `UITabBarController` in tab-and-sidebar mode, so iPadOS draws the top
/// tabs, the sidebar and its toggle, and a bottom bar in narrow windows.
/// The one Flutter view moves into whichever tab is selected; Flutter
/// draws only the content. Older iPads keep Flutter's own shells.
@available(iOS 18.0, *)
final class NativeIPadTabs: NSObject, UITabBarControllerDelegate {
  private let onSelect: (Int) -> Void
  private let onAdd: () -> Void
  private var controller: PadTabsController?

  /// A whole-window screen (Focus) is up: tabs, sidebar and + stay away.
  private var wholeWindow = false
  private var add: UIButton?
  private weak var flutter: FlutterViewController?
  private var hosts: [String: UIViewController] = [:]
  private var made: [String: UITab] = [:]
  private var blocked = false

  /// iPhone on iOS 26+ (ED-518): the system tab bar, as Structured's: the
  /// places spread across it and our + beside it, every place a tab (no
  /// sidebar on a phone).
  private let phone = UIDevice.current.userInterfaceIdiom == .phone

  /// The board's inset from the window's edge, as on iPhone (ED-124).
  private let edge: CGFloat = 21
  /// The +'s size: the height of iPadOS's top bar, and the touch minimum.
  private let size: CGFloat = 44
  private let gap: CGFloat = 6

  init(onSelect: @escaping (Int) -> Void, onAdd: @escaping () -> Void) {
    self.onSelect = onSelect
    self.onAdd = onAdd
  }

  /// Shows [items] with [selected] current, installing the controller as
  /// the window's root the first time.
  /// True while [configure] selects a tab Flutter chose.
  private var configuring = false

  func configure(
    _ args: [String: Any], selected tint: UIColor, accent: UIColor, onAccent: UIColor
  ) {
    let items = args["items"] as? [[String: Any]] ?? []
    let selected = args["selected"] as? Int ?? -1
    guard let tabs = install(accent: accent, onAccent: onAccent) else { return }
    tabs.view.tintColor = tint
    if phone { badge(tabs.tabBar, tint) }
    if let add { NativeAddButton.tint(add, accent: accent, onAccent: onAccent) }
    add?.accessibilityLabel = args["addLabel"] as? String
    // A whole-window screen keeps it away until it closes.
    add?.isHidden = wholeWindow || !(args["showAdd"] as? Bool ?? true)
    // One UITab per place for the controller's life: a tab owns its
    // container, and UIKit refuses a container shared by two tabs (the
    // set changes with width: Week is not a phone place).
    let wanted = items.enumerated().map { index, item in tab(item, index: index) }
    if tabs.tabs.map(\.identifier) != wanted.map(\.identifier) {
      tabs.setTabs(wanted, animated: false)
    }
    let target = tabs.tabs.first { ($0.userInfo as? NSNumber)?.intValue == selected }
    // Flutter chose this tab: UIKit's didSelectTab must not report it
    // back as a tap, which would send the tab to its root (a route into
    // Settings › Routines from Today landed on Settings, M20.3).
    if let target, tabs.selectedTab !== target {
      configuring = true
      tabs.selectedTab = target
      configuring = false
    }
    // Always: the first tab is selected before anything moves the Flutter
    // view into it, and a view outside the window stops drawing.
    if let current = tabs.selectedTab { adopt(into: current) }
    placeAdd()
  }

  /// While a Flutter sheet, dialog or menu is open the tabs stay put but
  /// refuse taps, so the page can't change under it. Not hidden: hiding
  /// gives back the bar's safe area and the page would jump under the
  /// open menu.
  func setVisible(_ visible: Bool) {
    blocked = !visible
    guard let add else { return }
    // The + is ours and changes no layout: it fades as on iPhone. On a
    // phone the bar fades too, as the iPhone's row did (ED-524): a Flutter
    // sheet's foot sits where the bar floats. A fade keeps the bar's room,
    // so nothing under the sheet moves.
    let views: [UIView] = phone ? [add, controller?.tabBar].compactMap { $0 } : [add]
    UIView.animate(withDuration: UIAccessibility.isReduceMotionEnabled ? 0 : 0.2) {
      for view in views { view.alpha = visible ? 1 : 0 }
    }
    for view in views {
      view.isUserInteractionEnabled = visible
      view.accessibilityElementsHidden = !visible
    }
  }

  /// While a whole-window screen is up (Focus, ED-285) the tabs and the
  /// sidebar go away and the Flutter view takes the window; back after.
  func setHidden(_ hidden: Bool) {
    wholeWindow = hidden
    guard let tabs = controller else { return }
    let animated = !UIAccessibility.isReduceMotionEnabled
    tabs.setTabBarHidden(hidden, animated: animated)
    tabs.sidebar.isHidden = hidden
    add?.isHidden = hidden
    add?.accessibilityElementsHidden = hidden
  }

  // MARK: Building

  private func install(accent: UIColor, onAccent: UIColor) -> PadTabsController? {
    if let controller { return controller }
    let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
    guard let window = scenes.flatMap(\.windows).first(where: \.isKeyWindow)
      ?? scenes.first?.windows.first,
      let flutter = window.rootViewController as? FlutterViewController
    else { return nil }
    let tabs = PadTabsController()
    tabs.mode = .tabSidebar
    tabs.delegate = self
    tabs.onLayout = { [weak self] in self?.placeAdd() }
    let add = NativeAddButton.make(accent: accent, onAccent: onAccent)
    add.addAction(UIAction { [weak self] _ in self?.onAdd() }, for: .touchUpInside)
    tabs.view.addSubview(add)
    self.add = add
    self.flutter = flutter
    window.rootViewController = tabs
    controller = tabs
    return tabs
  }

  /// The Inbox badge in the theme's colour, not iOS's red (ED-516).
  private func badge(_ bar: UITabBar, _ tint: UIColor) {
    let look = bar.standardAppearance.copy()
    for item in [look.stackedLayoutAppearance, look.inlineLayoutAppearance,
                 look.compactInlineLayoutAppearance] {
      item.normal.badgeBackgroundColor = tint
      item.selected.badgeBackgroundColor = tint
    }
    bar.standardAppearance = look
    bar.scrollEdgeAppearance = look
  }

  /// The place's tab, made once and updated in place.
  private func tab(_ item: [String: Any], index: Int) -> UITab {
    let id = item["id"] as? String ?? String(index)
    let tab =
      made[id]
      ?? UITab(title: "", image: nil, identifier: id) { [weak self] _ in
        self?.host(for: id) ?? UIViewController()
      }
    made[id] = tab
    tab.title = item["label"] as? String ?? ""
    tab.image = NativeSymbols.image(item["symbol"] as? String ?? "")
    let badge = item["badge"] as? Int ?? 0
    tab.badgeValue = badge > 0 ? (badge > 99 ? "99+" : String(badge)) : nil
    // Settings is never a tab: the sidebar only, last (ED-265, ED-238).
    // The places are fixed, so there is nothing to rearrange.
    tab.preferredPlacement = !phone && item["foot"] as? Bool == true ? .sidebarOnly : .fixed
    tab.userInfo = index as NSNumber
    return tab
  }

  /// One plain container per tab; the Flutter view lives in the current one.
  private func host(for id: String) -> UIViewController {
    if let host = hosts[id] { return host }
    let host = UIViewController()
    hosts[id] = host
    return host
  }

  /// Moves the Flutter view into [tab]'s container.
  private func adopt(into tab: UITab) {
    guard let flutter else { return }
    let host = host(for: tab.identifier)
    if flutter.parent === host { return }
    flutter.willMove(toParent: nil)
    flutter.view.removeFromSuperview()
    flutter.removeFromParent()
    host.addChild(flutter)
    flutter.view.frame = host.view.bounds
    flutter.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    host.view.addSubview(flutter.view)
    flutter.didMove(toParent: host)
    // Leaving the window (the root swap, a move) tells Flutter its view
    // disappeared, and the engine stops drawing until it hears the view
    // appear again: say so once any disappear in progress has ended.
    let appear = { [weak flutter] in
      flutter?.beginAppearanceTransition(true, animated: false)
      flutter?.endAppearanceTransition()
    }
    if let root = flutter as? DotFlutterViewController {
      root.afterDisappearing(appear)
    } else {
      appear()
    }
  }

  // MARK: The +

  /// The + at the window's trailing edge, level with iPadOS's top
  /// bar (E-R2-1 1b). With the sidebar docked there is no top bar: the +
  /// keeps the same band and the content starts below it, so the + never
  /// covers the page's own header. In a compact window it sits beside
  /// the bottom tab bar, as on iPhone.
  private func placeAdd() {
    guard let tabs = controller, let add else { return }
    if phone {
      // The phone: the bar narrowed to leave the + its place beside it,
      // as in a narrow iPad window (ED-518; iOS 27 shows a round search
      // tab inline, so the + is ours, not a tab).
      if tabs.tabBar.isHidden || wholeWindow { add.isHidden = true; return }
      add.isHidden = false
      placeCompact(tabs, add)
      tabs.view.bringSubviewToFront(add)
      return
    }
    let view = tabs.view!
    let x = view.bounds.maxX - view.safeAreaInsets.right - edge - size
    var reserve: CGFloat = 0
    if let bar = Self.topBar(in: view) {
      let band = bar.convert(bar.bounds, to: view)
      add.frame = CGRect(x: x, y: band.midY - size / 2, width: size, height: size)
    } else if tabs.traitCollection.horizontalSizeClass == .compact, !tabs.tabBar.isHidden {
      placeCompact(tabs, add)
      reserve = Self.windowControls(in: view)
    } else {
      add.frame = CGRect(x: x, y: view.safeAreaInsets.top, width: size, height: size)
      reserve = add.isHidden ? 0 : size
    }
    view.bringSubviewToFront(add)
    for host in hosts.values where host.additionalSafeAreaInsets.top != reserve {
      host.additionalSafeAreaInsets.top = reserve
    }
  }

  /// A compact window is the phone (ED-104): the bar from the leading
  /// inset to 6 short of the +, the + as tall as the capsule (ED-124).
  private func placeCompact(_ tabs: PadTabsController, _ add: UIButton) {
    let view = tabs.view!
    let bar = tabs.tabBar
    let inset = view.safeAreaInsets
    var frame = bar.frame
    frame.origin.x = inset.left + edge
    // The + is as tall as the capsule (ED-124: 63 on a phone).
    let plus = phone ? max(size, add.bounds.width > 0 ? add.bounds.width : 63) : size
    frame.size.width = view.bounds.width - inset.left - inset.right - 2 * edge - plus - gap
    if !add.isHidden, bar.frame != frame {
      bar.frame = frame
      bar.layoutIfNeeded()
    }
    var platter = bar.subviews.first { String(describing: type(of: $0)).contains("Platter") }
    // The phone: iOS draws its capsule inset inside a narrowed bar, so the
    // bar grows by that margin and the capsule itself fills the room up to
    // the +, the tabs spread across it (ED-518).
    if phone, !add.isHidden, let shown = platter, shown.bounds.width > 0 {
      let margin = frame.width - shown.bounds.width
      if margin > 1 {
        frame.origin.x -= margin / 2
        frame.size.width += margin
        bar.frame = frame
        bar.layoutIfNeeded()
        platter = bar.subviews.first { String(describing: type(of: $0)).contains("Platter") }
      }
    }
    let capsule = (platter ?? bar).convert((platter ?? bar).bounds, to: view)
    add.frame = CGRect(
      x: capsule.maxX + gap, y: capsule.midY - capsule.height / 2,
      width: capsule.height, height: capsule.height)
  }

  /// How far a narrow window's content must start below the safe area to
  /// clear iPadOS 26's window buttons (close, minimise, full screen) at
  /// its top-leading corner. Wider windows carry them in the top bar's
  /// row; a narrow one has no top bar, so the page's date ran under them
  /// (M21.3, Stage Manager). 0 when the window has no buttons there.
  private static func windowControls(in view: UIView) -> CGFloat {
    guard #available(iOS 26.0, *) else { return 0 }
    let corner = view.directionalEdgeInsets(for: .safeArea(cornerAdaptation: .vertical))
    return max(0, corner.top - view.safeAreaInsets.top)
  }

  /// iPadOS's floating top bar, when it shows. No public API reports its
  /// frame (as with the iPhone's capsule, ED-132), so find it by type.
  private static func topBar(in view: UIView) -> UIView? {
    var queue = [view]
    while !queue.isEmpty {
      let next = queue.removeFirst()
      if String(describing: type(of: next)).contains("FloatingTabBar"), next !== view {
        let shown = !next.isHidden && next.alpha > 0.01 && next.bounds.height > 0
        return shown ? next : nil
      }
      queue.append(contentsOf: next.subviews)
    }
    return nil
  }

  // MARK: UITabBarControllerDelegate

  func tabBarController(_ tabBarController: UITabBarController, shouldSelectTab tab: UITab) -> Bool {
    if blocked { return false }
    return true
  }

  func tabBarController(
    _ tabBarController: UITabBarController, didSelectTab selectedTab: UITab,
    previousTab: UITab?
  ) {
    adopt(into: selectedTab)
    if configuring { return }
    if let index = (selectedTab.userInfo as? NSNumber)?.intValue { onSelect(index) }
  }
}

/// The tab controller, reporting each layout so the + can follow the bar.
@available(iOS 18.0, *)
final class PadTabsController: UITabBarController {
  var onLayout: (() -> Void)?

  override func viewDidLayoutSubviews() {
    super.viewDidLayoutSubviews()
    onLayout?()
  }
}

/// The + (ED-124) in the theme's accent (ED-516): prominent glass on
/// iOS 26, a solid circle before (ED-128 D2). The iPhone row and the iPad
/// share it.
enum NativeAddButton {
  private static let plus = UIImage(
    systemName: "plus",
    withConfiguration: UIImage.SymbolConfiguration(pointSize: 22, weight: .semibold))

  static func make(accent: UIColor, onAccent: UIColor) -> UIButton {
    var config: UIButton.Configuration
    if #available(iOS 26.0, *) {
      config = .prominentGlass()
    } else {
      config = .filled()
    }
    config.cornerStyle = .capsule
    let button = UIButton(configuration: config)
    tint(button, accent: accent, onAccent: onAccent)
    return button
  }

  /// Recolours [button] when the theme changes.
  static func tint(_ button: UIButton, accent: UIColor, onAccent: UIColor) {
    guard var config = button.configuration else { return }
    // The glyph in its own colour: the glass's vibrancy turned a dark
    // glyph olive on a light accent in dark mode.
    config.image = plus?.withTintColor(onAccent, renderingMode: .alwaysOriginal)
    config.baseForegroundColor = onAccent
    if #available(iOS 26.0, *) {
      button.tintColor = accent
    } else {
      config.baseBackgroundColor = accent
    }
    button.configuration = config
  }
}

extension UIColor {
  /// A colour from Flutter's ARGB int.
  convenience init(argb: Int) {
    self.init(
      red: CGFloat((argb >> 16) & 0xFF) / 255,
      green: CGFloat((argb >> 8) & 0xFF) / 255,
      blue: CGFloat(argb & 0xFF) / 255,
      alpha: CGFloat((argb >> 24) & 0xFF) / 255)
  }
}

/// SF Symbols for native chrome (ED-260), and the app's Today dot.
enum NativeSymbols {
  static func image(_ name: String) -> UIImage? {
    if name == "dot" {
      let size = CGSize(width: 24, height: 24)
      return UIGraphicsImageRenderer(size: size).image { _ in
        UIBezierPath(ovalIn: CGRect(x: 5, y: 5, width: 14, height: 14)).fill()
      }.withRenderingMode(.alwaysTemplate)
    }
    return UIImage(systemName: name)
  }
}



