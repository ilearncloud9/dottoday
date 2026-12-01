import Flutter
import UIKit

/// The iPhone's native bottom row (ED-124, ED-128 N3): a genuine UIKit tab
/// bar with the + on its line, over the Flutter content. Flutter says
/// what it shows (`configure`) and when it hides under a Flutter sheet or
/// dialog (`visible`); taps go back as `select` and `add`.
///
/// iOS 26 and later draw the system's Liquid Glass capsule and a
/// prominent-glass + in the theme's accent; iOS 16–25 get F2: the system material bar rounded to
/// a capsule and a solid + (ED-128 D2). Geometry: the bar 21 from the
/// left and bottom, the + 21 from the right and bottom, 6 apart, the + as
/// tall as the bar (ED-124).
final class NativeTabBar: NSObject, UITabBarDelegate {
  static let shared = NativeTabBar()

  private var channel: FlutterMethodChannel?
  private var bar: CapsuleTabBar?
  private var addHeight: NSLayoutConstraint?
  private var add: UIButton?
  private var addLabel = ""
  private var accessibilityObservers: [NSObjectProtocol] = []

  /// The board's insets (ED-124).
  private let edge: CGFloat = 21
  private let gap: CGFloat = 6

  /// The capsule's height before iOS reports its own (ED-124: 63).
  private let capsule: CGFloat = 63

  /// Dottoday teal, light and dark (ED-262: trait-resolving), until
  /// Flutter sends the theme's own colour.
  private static let teal = UIColor { traits in
    traits.userInterfaceStyle == .dark
      ? UIColor(red: 0x5B / 255, green: 0xC4 / 255, blue: 0xB8 / 255, alpha: 1)
      : UIColor(red: 0x11 / 255, green: 0x61 / 255, blue: 0x5C / 255, alpha: 1)
  }

  /// The theme's colours from each `configure` (ED-516), so the bar
  /// follows Settings › Appearance: [selected] (the accent's text shade,
  /// 4.5:1) for the selected tab and the badge; [accent] and [onAccent]
  /// for the + and its glyph.
  private var selected: UIColor = NativeTabBar.teal
  private var accent: UIColor = NativeTabBar.teal
  private var onAccent: UIColor = .white

  /// Reads `selectedTint`, `accent` and `onAccent` (ARGB) when Flutter sends them.
  private func readTint(_ args: [String: Any]) {
    if let argb = args["selectedTint"] as? Int { selected = UIColor(argb: argb) }
    if let argb = args["accent"] as? Int { accent = UIColor(argb: argb) }
    if let argb = args["onAccent"] as? Int { onAccent = UIColor(argb: argb) }
  }

  func attach(to messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "dottoday/native_tab_bar", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self else { return result(nil) }
      switch call.method {
      case "available":
        // The iPhone row, or the iPad's tabs and sidebar (iPadOS 18+, R2-1);
        // nothing on older iPads, which keep Flutter's shells.
        result(self.kind)
      case "configure":
        let args = call.arguments as? [String: Any] ?? [:]
        self.readTint(args)
        if self.kind == "pad" { self.configurePad(args) } else { self.configure(args) }
        result(nil)
      case "visible":
        let visible = call.arguments as? Bool ?? true
        if self.kind == "pad" { self.padSetVisible(visible) } else { self.setVisible(visible) }
        result(nil)
      case "hidden":
        let hidden = call.arguments as? Bool ?? false
        if self.kind == "pad" { self.padSetHidden(hidden) } else { self.setVisible(!hidden) }
        result(nil)
      case "remove":
        self.remove()
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    self.channel = channel
  }

  /// "phone", "pad" (iPadOS 18+) or nil.
  private var kind: String? {
    switch UIDevice.current.userInterfaceIdiom {
    // iOS 26 iPhones use the system tab bar too (ED-518): the tabs spread
    // across the width with the + as its round tab, as Structured's.
    // Earlier iOS keeps the capsule row below.
    case .phone:
      if #available(iOS 26.0, *) { return "pad" }
      return "phone"
    case .pad:
      if #available(iOS 18.0, *) { return "pad" }
      return nil
    default: return nil
    }
  }

  /// The iPad's controller, made on first use (iPadOS 18+).
  private var pad: AnyObject?

  private func configurePad(_ args: [String: Any]) {
    guard #available(iOS 18.0, *) else { return }
    let tabs =
      (pad as? NativeIPadTabs)
      ?? NativeIPadTabs(
        onSelect: { [weak self] index in self?.channel?.invokeMethod("select", arguments: index) },
        onAdd: { [weak self] in self?.channel?.invokeMethod("add", arguments: nil) })
    pad = tabs
    tabs.configure(args, selected: selected, accent: accent, onAccent: onAccent)
  }

  private func padSetVisible(_ visible: Bool) {
    guard #available(iOS 18.0, *) else { return }
    (pad as? NativeIPadTabs)?.setVisible(visible)
  }

  private func padSetHidden(_ hidden: Bool) {
    guard #available(iOS 18.0, *) else { return }
    (pad as? NativeIPadTabs)?.setHidden(hidden)
  }

  // MARK: Building

  private var host: UIView? {
    let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
    let window = scenes.flatMap(\.windows).first { $0.isKeyWindow } ?? scenes.first?.windows.first
    return (window?.rootViewController as? FlutterViewController)?.view
  }

  private func install() -> (CapsuleTabBar, UIButton)? {
    if let bar, let add { return (bar, add) }
    guard let host else { return nil }
    let bar = CapsuleTabBar()
    bar.onCapsule = { [weak self] capsule in self?.align(to: capsule) }
    bar.delegate = self
    bar.tintColor = selected
    bar.translatesAutoresizingMaskIntoConstraints = false
    let add = makeAdd()
    add.translatesAutoresizingMaskIntoConstraints = false
    host.addSubview(bar)
    host.addSubview(add)
    let addHeight = add.heightAnchor.constraint(equalToConstant: capsule)
    NSLayoutConstraint.activate([
      bar.leadingAnchor.constraint(equalTo: host.leadingAnchor, constant: edge),
      bar.bottomAnchor.constraint(equalTo: host.bottomAnchor, constant: -edge),
      add.trailingAnchor.constraint(equalTo: host.trailingAnchor, constant: -edge),
      add.leadingAnchor.constraint(equalTo: bar.trailingAnchor, constant: gap),
      add.bottomAnchor.constraint(equalTo: host.bottomAnchor, constant: -edge),
      addHeight,
      add.widthAnchor.constraint(equalTo: add.heightAnchor),
    ])
    self.addHeight = addHeight
    if #unavailable(iOS 26.0) {
      styleCompat(bar)
      watchSolid(bar)
      bar.onTraits = { [weak self, weak bar] in
        guard let self, let bar else { return }
        self.styleCompat(bar)
      }
      bar.heightAnchor.constraint(equalToConstant: capsule).isActive = true
    }
    self.bar = bar
    self.add = add
    return (bar, add)
  }

  /// The shared + (ED-124) in the theme's accent, wired to `add`.
  private func makeAdd() -> UIButton {
    let button = NativeAddButton.make(accent: accent, onAccent: onAccent)
    button.addTarget(self, action: #selector(addTapped), for: .touchUpInside)
    return button
  }

  /// F2 (iOS 16–25): the system material bar, rounded to a capsule. Its
  /// classic blur does not turn opaque by itself (ED-131), so with Reduce
  /// Transparency or Increase Contrast on it is solid with a 1.5 outline in
  /// the secondary colour (ED-248 C, E-G4-7-States D4).
  private func styleCompat(_ bar: UITabBar) {
    let solid = UIAccessibility.isReduceTransparencyEnabled
      || UIAccessibility.isDarkerSystemColorsEnabled
    let look = UITabBarAppearance()
    if solid {
      look.configureWithOpaqueBackground()
      look.backgroundColor = card
      look.shadowColor = nil
    } else {
      look.configureWithDefaultBackground()
    }
    // Inactive items #6E6E73 (ED-154: 4.75:1; the system grey is 2.75:1);
    // the selected one is the theme's accent text shade (ED-516).
    for item in [look.stackedLayoutAppearance, look.inlineLayoutAppearance,
                 look.compactInlineLayoutAppearance] {
      item.normal.iconColor = tabOff
      item.normal.titleTextAttributes = [.foregroundColor: tabOff]
      item.selected.iconColor = selected
      item.selected.titleTextAttributes = [.foregroundColor: selected]
    }
    bar.standardAppearance = look
    if #available(iOS 15.0, *) { bar.scrollEdgeAppearance = look }
    bar.layer.cornerCurve = .continuous
    bar.clipsToBounds = true
    bar.layer.cornerRadius = 31.5
    bar.layer.borderWidth = solid ? 1.5 : 0
    bar.layer.borderColor = secondary.resolvedColor(with: bar.traitCollection).cgColor
  }

  /// Restyles the F2 bar when either setting changes.
  private func watchSolid(_ bar: UITabBar) {
    let names = [
      UIAccessibility.reduceTransparencyStatusDidChangeNotification,
      UIAccessibility.darkerSystemColorsStatusDidChangeNotification,
    ]
    accessibilityObservers = names.map { name in
      NotificationCenter.default.addObserver(forName: name, object: nil, queue: .main) {
        [weak self, weak bar] _ in
        guard let self, let bar else { return }
        self.styleCompat(bar)
      }
    }
  }

  /// Inactive tabs (app/lib/core/theme/tokens.dart: tabOff, ED-154).
  private let tabOff = UIColor { traits in
    traits.userInterfaceStyle == .dark
      ? UIColor(red: 0xC7 / 255, green: 0xBE / 255, blue: 0xC4 / 255, alpha: 1)
      : UIColor(red: 0x6E / 255, green: 0x6E / 255, blue: 0x73 / 255, alpha: 1)
  }

  /// The card and secondary roles with Increase Contrast's step
  /// (app/lib/core/theme/tokens.dart: card, DotContrast).
  private let card = UIColor { traits in
    traits.userInterfaceStyle == .dark
      ? UIColor(red: 0x28 / 255, green: 0x23 / 255, blue: 0x2A / 255, alpha: 1)
      : UIColor(red: 0xFF / 255, green: 0xFD / 255, blue: 0xF9 / 255, alpha: 1)
  }

  private let secondary = UIColor { traits in
    let more = traits.accessibilityContrast == .high
    if traits.userInterfaceStyle == .dark {
      return more
        ? UIColor(red: 0xDD / 255, green: 0xD5 / 255, blue: 0xD9 / 255, alpha: 1)
        : UIColor(red: 0xC7 / 255, green: 0xBE / 255, blue: 0xC4 / 255, alpha: 1)
    }
    return more
      ? UIColor(red: 0x4E / 255, green: 0x47 / 255, blue: 0x57 / 255, alpha: 1)
      : UIColor(red: 0x6A / 255, green: 0x62 / 255, blue: 0x73 / 255, alpha: 1)
  }

  /// iOS 26 sizes the glass capsule to its tabs, centres it at the top
  /// of the bar and leaves room below for the home indicator. Move the bar
  /// so the capsule's right edge sits 6 from the + and its bottom 21 from
  /// the screen's, and size the + to the capsule (ED-124, ED-132: from the
  /// rendered capsule, on every layout pass).
  /// iOS 26 draws its glass capsule narrower than the bar: the capsule,
  /// the gap and the + move together to the screen's centre (owner,
  /// ED-517; was flush right against the +).
  private func align(to capsule: CGRect) {
    guard let bar, let add, let host = bar.superview else { return }
    let addWidth = capsule.height
    let group = capsule.width + gap + addWidth
    let left = max(edge, (host.bounds.width - group) / 2)
    let shift = CGAffineTransform(
      translationX: left - (edge + capsule.minX),
      y: bar.bounds.height - capsule.maxY)
    if bar.transform != shift { bar.transform = shift }
    // The + is laid out flush right; it follows the capsule.
    let addShift = CGAffineTransform(
      translationX: left + capsule.width + gap - (host.bounds.width - edge - addWidth),
      y: 0)
    if add.transform != addShift { add.transform = addShift }
    if addHeight?.constant != capsule.height { addHeight?.constant = capsule.height }
  }

  // MARK: Updating

  private func configure(_ args: [String: Any]) {
    guard let (bar, add) = install() else { return }
    bar.tintColor = selected
    NativeAddButton.tint(add, accent: accent, onAccent: onAccent)
    if #unavailable(iOS 26.0) { styleCompat(bar) }
    let items = (args["items"] as? [[String: Any]] ?? []).enumerated().map { index, item in
      tabItem(item, index: index)
    }
    bar.setItems(items, animated: false)
    let selected = args["selected"] as? Int ?? -1
    bar.selectedItem = items.indices.contains(selected) ? items[selected] : nil
    addLabel = args["addLabel"] as? String ?? ""
    add.accessibilityLabel = addLabel
    add.isHidden = !(args["showAdd"] as? Bool ?? true)
    bar.isHidden = items.isEmpty
  }

  private func tabItem(_ item: [String: Any], index: Int) -> UITabBarItem {
    let title = item["label"] as? String
    let symbol = item["symbol"] as? String ?? ""
    let selected = item["selectedSymbol"] as? String ?? symbol
    let tab = UITabBarItem(title: title, image: image(symbol), selectedImage: image(selected))
    tab.tag = index
    if let badge = item["badge"] as? Int, badge > 0 {
      tab.badgeValue = badge > 99 ? "99+" : String(badge)
      tab.badgeColor = self.selected
    }
    tab.accessibilityLabel = item["semanticLabel"] as? String ?? title
    return tab
  }

  private func image(_ name: String) -> UIImage? { NativeSymbols.image(name) }

  /// Fades the row out while a Flutter sheet or dialog is open over it,
  /// and back when it closes.
  private func setVisible(_ visible: Bool) {
    let views = [bar, add].compactMap { $0 }
    let reduce = UIAccessibility.isReduceMotionEnabled
    UIView.animate(withDuration: reduce ? 0 : 0.2) {
      for view in views { view.alpha = visible ? 1 : 0 }
    }
    for view in views {
      view.isUserInteractionEnabled = visible
      view.accessibilityElementsHidden = !visible
    }
  }

  private func remove() {
    bar?.removeFromSuperview()
    add?.removeFromSuperview()
    bar = nil
    add = nil
  }

  // MARK: Taps

  func tabBar(_ tabBar: UITabBar, didSelect item: UITabBarItem) {
    channel?.invokeMethod("select", arguments: item.tag)
  }

  @objc private func addTapped() {
    channel?.invokeMethod("add", arguments: nil)
  }
}


/// A tab bar that reports where iOS 26 drew its glass capsule after each
/// layout; earlier systems have none and report nothing.
final class CapsuleTabBar: UITabBar {
  var onCapsule: ((CGRect) -> Void)?

  /// Light/dark or contrast changed: the F2 outline's colour is a CGColor.
  var onTraits: (() -> Void)?

  override func traitCollectionDidChange(_ previous: UITraitCollection?) {
    super.traitCollectionDidChange(previous)
    onTraits?()
  }

  override func layoutSubviews() {
    super.layoutSubviews()
    let platter = subviews.first { String(describing: type(of: $0)).contains("Platter") }
    if let platter { onCapsule?(platter.frame) }
  }
}
