import AudioToolbox
import Cocoa
import UserNotifications
import EventKit
import FlutterMacOS

@main
class AppDelegate: FlutterAppDelegate {
  /// Links opened before Dart asked for them (a cold start), oldest first.
  private var pendingLinks: [String] = []
  private var linkChannel: FlutterMethodChannel?
  private var dartListening = false
  private var statusChannel: FlutterMethodChannel?
  private let calendars = CalendarBridge()
  private let contextMenus = ContextMenuBridge()
  private let colourSampler = ColourSamplerBridge()
  private let alerts = AlertBridge()
  private lazy var nextUp = DayDotStatusItem(
    open: { [weak self] link in
      NSApp.activate(ignoringOtherApps: true)
      self?.deliver(link)
    },
    act: { [weak self] action in self?.statusChannel?.invokeMethod("action", arguments: action) })
  /// Window › Show Now ⌥⌘0 (M20.9 part 7): the same snapshot and actions.
  private lazy var nowWindow = NowMiniWindow(
    open: { [weak self] link in
      NSApp.activate(ignoringOtherApps: true)
      self?.deliver(link)
    },
    act: { [weak self] action in self?.statusChannel?.invokeMethod("action", arguments: action) })

  override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
    return true
  }

  override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
    return true
  }

  /// The macOS embedder doesn't pass opened URLs to the router the way iOS
  /// and Android do, so links go over `dottoday/deep_links`
  /// (lib/core/router/native_deep_links.dart, docs/09 M5.0).
  func attachDeepLinks(to controller: FlutterViewController) {
    let channel = FlutterMethodChannel(
      name: "dottoday/deep_links", binaryMessenger: controller.engine.binaryMessenger)
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self, call.method == "takePending" else {
        result(FlutterMethodNotImplemented)
        return
      }
      self.dartListening = true
      result(self.pendingLinks)
      self.pendingLinks.removeAll()
    }
    linkChannel = channel

    // The day dot in the menu bar (docs/02 F9, M5.5, M9.6): the app sends
    // the day snapshot after every change, which the Now mini window
    // reads too; Done / +5 / +15 / +30 come back as `action`
    // (lib/data/widgets/mac_menu_actions.dart); `toggleNow` is Window ›
    // Show Now.
    let status = FlutterMethodChannel(
      name: "dottoday/status_item", binaryMessenger: controller.engine.binaryMessenger)
    status.setMethodCallHandler { [weak self] call, result in
      switch (call.method, call.arguments) {
      case ("update", let json as String):
        self?.nextUp.update(json: json)
        self?.nowWindow.update(json: json)
        result(nil)
      case ("toggleNow", _):
        self?.nowWindow.toggle()
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    statusChannel = status

    // Device calendars (docs/09 M7.1b): EventKit, read-only.
    calendars.attach(to: controller.engine.binaryMessenger)
    // Right-click menus are the system's own (ED-239).
    contextMenus.attach(to: controller)
    colourSampler.attach(to: controller)
    alerts.attach(to: controller)

    // Reminder sound previews (docs/09 M8.4d).
    SoundBridge.shared.attach(to: controller.engine.binaryMessenger)

    // On-device model, Foundation Models (docs/09 M10.1).
    ThinkingBridge.register(controller.engine.binaryMessenger)
    // Dictation, on the device only (M14.4, ADR-0014).
    SpeechBridge.register(controller.engine.binaryMessenger)
    // Reduce Transparency, which Flutter does not report (ED-248 C).
    ReduceTransparencyBridge.shared.attach(to: controller.engine.binaryMessenger)

    // The share extension's queue (docs/09 M12.4).
    IntentQueueBridge.shared.attach(to: controller.engine.binaryMessenger)

    // Wake, clock and calendar changes (docs/04 §4 "Triggers").
    SystemEventsBridge.shared.attach(to: controller.engine.binaryMessenger)
    // Whole-series edits of repeating calendar events (docs/02 F5.7).
    CalendarSeriesBridge.shared.attach(to: controller.engine.binaryMessenger)
  }

  /// Sends [link] to the router, or keeps it until Dart listens.
  private func deliver(_ link: String) {
    if dartListening {
      linkChannel?.invokeMethod("open", arguments: link)
    } else {
      pendingLinks.append(link)
    }
  }

  override func application(_ application: NSApplication, open urls: [URL]) {
    super.application(application, open: urls)
    for url in urls where url.scheme == "dottoday" {
      deliver(url.absoluteString)
    }
  }
}

/// What macOS announces while the app runs, on `dottoday/system_events`
/// (lib/data/system/system_events.dart, docs/04 §4 "Triggers"), so Dart acts on the
/// event instead of checking on a timer: `wake` after sleep (timers may
/// have slept through their moment), `clock` when the day turns over or
/// the time or zone changes, `calendar` when the calendars change.
final class SystemEventsBridge {
  static let shared = SystemEventsBridge()
  private var channel: FlutterMethodChannel?
  /// Only observed; reading goes through CalendarBridge.
  private var store: EKEventStore?
  private var observers: [NSObjectProtocol] = []

  func attach(to messenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(name: "dottoday/system_events", binaryMessenger: messenger)
    guard observers.isEmpty else { return }
    observers.append(
      NSWorkspace.shared.notificationCenter.addObserver(
        forName: NSWorkspace.didWakeNotification, object: nil, queue: .main
      ) { [weak self] _ in self?.send("wake") })
    let center = NotificationCenter.default
    for name in [Notification.Name.NSCalendarDayChanged, .NSSystemClockDidChange, .NSSystemTimeZoneDidChange] {
      observers.append(
        center.addObserver(forName: name, object: nil, queue: .main) { [weak self] _ in
          self?.send("clock")
        })
    }
    // Access is granted in a system prompt or Settings while the app is
    // in the background; a store made before that never reports changes.
    observers.append(
      center.addObserver(forName: NSApplication.didBecomeActiveNotification, object: nil, queue: .main) {
        [weak self] _ in self?.watchCalendars()
      })
    watchCalendars()
  }

  private func watchCalendars() {
    guard store == nil, Self.calendarReadable() else { return }
    let store = EKEventStore()
    self.store = store
    observers.append(
      NotificationCenter.default.addObserver(
        forName: .EKEventStoreChanged, object: store, queue: .main
      ) { [weak self] _ in self?.send("calendar") })
  }

  private static func calendarReadable() -> Bool {
    let status = EKEventStore.authorizationStatus(for: .event)
    if #available(macOS 14.0, *) { return status == .fullAccess }
    return status == .authorized
  }

  private func send(_ event: String) {
    channel?.invokeMethod(event, arguments: nil)
  }
}

/// Reminder sound previews on `dottoday/sound` (lib/data/notifications/sound/
/// sound_player.dart, docs/09 M8.4d): plays a sound from the app bundle's
/// Resources (tool/xcode_add_sounds.rb; the sandbox can't write the
/// container's Library/Sounds, M8.5) as a system sound. Only plain catalogue
/// file names are accepted (docs/12).
final class SoundBridge {
  static let shared = SoundBridge()
  private var channel: FlutterMethodChannel?
  /// The sound still playing: a new one or `stop` disposes it, which cuts
  /// it off, so a picker never stacks previews (docs/12 §6). The token
  /// tells a finished sound's completion from a reused id's. Main thread.
  private var playing: (id: SystemSoundID, token: Int)?
  private var nextToken = 0

  func attach(to messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "dottoday/sound", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      // A Mac has no silent switch to read (docs/12 §6): never claim
      // muted; system sounds obey the switch on their own.
      if call.method == "isMuted" {
        result(false)
        return
      }
      if call.method == "stop" {
        self.stop()
        result(nil)
        return
      }
      // The notification permission as the OS has it (ED-534 follow-up):
      // a restored or migrated device keeps the app's own "asked" note
      // but starts over here, so Dart asks the OS, not the note.
      if call.method == "permission" {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
          let name: String
          switch settings.authorizationStatus {
          case .notDetermined: name = "notAsked"
          case .denied: name = "denied"
          default: name = "granted"
          }
          DispatchQueue.main.async { result(name) }
        }
        return
      }
      guard call.method == "play", let name = call.arguments as? String else {
        result(FlutterMethodNotImplemented)
        return
      }
      result(self.play(name))
    }
    self.channel = channel
  }

  private func play(_ name: String) -> FlutterError? {
    guard name.range(of: "^[a-z][a-z0-9_]{0,63}\\.(wav|caf)$", options: .regularExpression) != nil
    else { return FlutterError(code: "bad_sound", message: nil, details: nil) }
    guard let url = Bundle.main.url(forResource: name, withExtension: nil) else {
      return FlutterError(code: "no_sound", message: nil, details: nil)
    }
    var id: SystemSoundID = 0
    guard AudioServicesCreateSystemSoundID(url as CFURL, &id) == kAudioServicesNoError else {
      return FlutterError(code: "no_sound", message: nil, details: nil)
    }
    stop()
    nextToken += 1
    let token = nextToken
    playing = (id, token)
    AudioServicesPlaySystemSoundWithCompletion(id) {
      DispatchQueue.main.async {
        guard self.playing?.token == token else { return }
        self.stop()
      }
    }
    return nil
  }

  private func stop() {
    guard let id = playing?.id else { return }
    playing = nil
    AudioServicesDisposeSystemSoundID(id)
  }
}
