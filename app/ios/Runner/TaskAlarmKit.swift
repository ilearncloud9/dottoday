import AppIntents
import Foundation
import os

#if canImport(AlarmKit)
  import AlarmKit
  import SwiftUI

  /// What a task alarm carries for AlarmKit (ED-526): the task's title. No
  /// countdown, so no Live Activity draws it: iOS shows the alert itself.
  @available(iOS 26.0, *)
  struct TaskAlarmMetadata: AlarmMetadata {
    var title: String
  }

  /// One task alarm as the app hands it over (lib/data/notifications/
  /// os_alarm_gateway.dart `syncTaskAlarms`). Kept in the App Group by
  /// AlarmKit id, so Stop and Snooze work with the app closed.
  struct TaskAlarmSpec: Codable, Equatable {
    /// "task:<notification id>": never a Wake Up id (`wakeup:…`).
    var id: String
    var notificationId: Int
    var occurrenceId: String
    var fireAtMs: Int64
    var sound: String
    var title: String
    var stop: String
    var snooze: String
    var snoozeMin: Int
    /// The task's start when armed (0 for the test): see [liveKey].
    var taskStartMs: Int64 = 0
    /// Re-armed by Snooze: kept while its task is still planned ([liveKey]).
    var snoozed = false

    /// How the app names this task while it is still planned at the same
    /// start (lib/domain/notifications/task_alarm.dart `liveKey`).
    var liveKey: String { "\(occurrenceId)@\(taskStartMs)" }

    init?(_ map: [String: Any]) {
      guard let id = map["id"] as? String, let n = map["notificationId"] as? NSNumber,
        let occurrence = map["occurrenceId"] as? String, let fireAt = map["fireAtMs"] as? NSNumber,
        let sound = map["sound"] as? String, let title = map["title"] as? String,
        let stop = map["stop"] as? String, let snooze = map["snooze"] as? String
      else { return nil }
      self.id = id
      notificationId = n.intValue
      occurrenceId = occurrence
      fireAtMs = fireAt.int64Value
      self.sound = sound
      self.title = title
      self.stop = stop
      self.snooze = snooze
      snoozeMin = (map["snoozeMin"] as? NSNumber)?.intValue ?? 0
      taskStartMs = (map["taskStartMs"] as? NSNumber)?.int64Value ?? 0
    }
  }

  /// Task alarms in AlarmKit (ED-526, M21.4 part 3): iOS 26+ with alarms
  /// allowed; otherwise the app rings them as loud, time-sensitive
  /// notifications. Their own store and ids, so a Wake Up sync never
  /// cancels them and theirs never cancels a Wake Up ([owns]).
  @available(iOS 26.0, *)
  enum TaskAlarms {
    private static let storeKey = "task_alarms"
    private static let stopsKey = "task_alarm_stops"
    private static let testId = "task:test"
    private static var manager: AlarmManager { .shared }

    /// Whether AlarmKit [id] is a task alarm (Wake Up leaves it alone).
    static func owns(_ id: UUID) -> Bool { load()[id.uuidString] != nil }

    /// Makes [specs] the armed task alarms; returns the notification ids
    /// armed, which the app then leaves off the notification path (R-10).
    /// One ringing stays; one re-armed by Snooze stays while its task is in
    /// [tasks] (done, deleted or moved, it ends: M21.4 part 5). One sync at
    /// a time with Wake Up's and Snooze ([AlarmSyncLock]).
    static func sync(_ specs: [TaskAlarmSpec], tasks: Set<String>) async -> [Int] {
      await AlarmSyncLock.run { await locked(specs, tasks: tasks) }
    }

    private static func locked(_ specs: [TaskAlarmSpec], tasks: Set<String>) async -> [Int] {
      let stored = load()
      let live = (try? manager.alarms) ?? []
      let wanted = manager.authorizationState == .authorized ? specs : []
      // The page's test (ED-530) is no planned alarm: a sync leaves it.
      func held(_ alarm: Alarm) -> Bool {
        if alarm.state != .scheduled || alarm.id == WakeUpAlarms.uuid(testId) { return true }
        guard let spec = stored[alarm.id.uuidString], spec.snoozed else { return false }
        return tasks.contains(spec.liveKey)
      }
      var next: [String: TaskAlarmSpec] = [:]
      for alarm in live where stored[alarm.id.uuidString] != nil {
        let key = alarm.id.uuidString
        if held(alarm) {
          next[key] = stored[key]
          continue
        }
        let same = wanted.contains { WakeUpAlarms.uuid($0.id) == alarm.id && $0 == stored[key] }
        if !same { try? manager.cancel(id: alarm.id) }
      }
      // Claimed in the store before iOS has them, so a Wake Up sync never
      // takes one for its own stray alarm (M21.4 part 5).
      var claimed = next
      for spec in wanted { claimed[WakeUpAlarms.uuid(spec.id).uuidString] = spec }
      save(claimed)
      var armed: [Int] = []
      for spec in wanted {
        let key = WakeUpAlarms.uuid(spec.id).uuidString
        guard next[key] == nil else { continue }
        let same = live.contains { $0.id.uuidString == key && $0.state == .scheduled } && stored[key] == spec
        if !same {
          guard await tryArm(spec) else { continue }
        }
        next[key] = spec
        armed.append(spec.notificationId)
      }
      save(next)
      return armed
    }

    /// The Task alarms page's test (ED-530): rings [spec] apart from the
    /// synced set; false without permission, so the app sends a
    /// notification instead.
    static func test(_ spec: TaskAlarmSpec) async -> Bool {
      await AlarmSyncLock.run { await lockedTest(spec) }
    }

    private static func lockedTest(_ spec: TaskAlarmSpec) async -> Bool {
      guard manager.authorizationState == .authorized else { return false }
      let id = WakeUpAlarms.uuid(testId)
      try? manager.cancel(id: id)
      var test = spec
      test.id = testId
      var stored = load()
      stored[id.uuidString] = test
      save(stored)
      guard await tryArm(test) else {
        stored[id.uuidString] = nil
        save(stored)
        return false
      }
      return true
    }

    /// Stop (`StopTaskAlarmIntent`): ends the ring and notes the task, so
    /// the app opens on its card (Start now, Snooze, Not today).
    static func stop(_ key: String) {
      guard let id = UUID(uuidString: key) else { return }
      try? manager.stop(id: id)
      var stored = load()
      guard let spec = stored[key] else { return }
      stored[key] = nil
      save(stored)
      var stops = DotStore.shared?.stringArray(forKey: stopsKey) ?? []
      stops.append(spec.occurrenceId)
      DotStore.shared?.set(stops, forKey: stopsKey)
    }

    /// Snooze (`SnoozeTaskAlarmIntent`): ends this ring and rings again
    /// `snoozeMin` from now, with the app closed.
    static func snooze(_ key: String) async {
      await AlarmSyncLock.run { await lockedSnooze(key) }
    }

    private static func lockedSnooze(_ key: String) async {
      guard let id = UUID(uuidString: key) else { return }
      try? manager.stop(id: id)
      var stored = load()
      guard var spec = stored[key], spec.snoozeMin > 0 else { return }
      spec.snoozed = true
      spec.fireAtMs = Int64((Date().timeIntervalSince1970 + Double(spec.snoozeMin * 60)) * 1000)
      try? manager.cancel(id: id)
      // Saved first, so a Wake Up sync sees it as a task alarm.
      stored[key] = spec
      save(stored)
      guard await tryArm(spec) else {
        stored[key] = nil
        save(stored)
        return
      }
    }

    /// The tasks stopped since the last drain, oldest first; clears them.
    static func drainStops() -> [String] {
      let stops = DotStore.shared?.stringArray(forKey: stopsKey) ?? []
      DotStore.shared?.removeObject(forKey: stopsKey)
      return stops
    }

    /// Cancels every task alarm (a change of owner).
    static func disarmAll() {
      for key in load().keys {
        if let id = UUID(uuidString: key) { try? manager.cancel(id: id) }
      }
      save([:])
    }

    /// Logs the alarm id and the error only; titles are PII.
    @discardableResult
    private static func tryArm(_ spec: TaskAlarmSpec) async -> Bool {
      do {
        try await arm(spec)
        return true
      } catch {
        log.error("arm \(spec.id, privacy: .public) failed: \(String(describing: error), privacy: .public)")
        return false
      }
    }

    private static let log = Logger(subsystem: "app.dottoday.planner", category: "TaskAlarms")

    private static func arm(_ spec: TaskAlarmSpec) async throws {
      let id = WakeUpAlarms.uuid(spec.id)
      let snooze =
        spec.snoozeMin > 0
        ? AlarmButton(text: words(spec.snooze), textColor: .white, systemImageName: "moon.zzz.fill") : nil
      let behavior: AlarmPresentation.Alert.SecondaryButtonBehavior? = snooze == nil ? nil : .custom
      let alert: AlarmPresentation.Alert
      if #available(iOS 26.1, *) {
        alert = .init(title: words(spec.title), secondaryButton: snooze, secondaryButtonBehavior: behavior)
      } else {
        alert = .init(
          title: words(spec.title),
          stopButton: AlarmButton(text: words(spec.stop), textColor: .white, systemImageName: "stop.fill"),
          secondaryButton: snooze, secondaryButtonBehavior: behavior)
      }
      let config = AlarmManager.AlarmConfiguration(
        schedule: .fixed(Date(timeIntervalSince1970: Double(spec.fireAtMs) / 1000)),
        attributes: AlarmAttributes(
          presentation: AlarmPresentation(alert: alert),
          metadata: TaskAlarmMetadata(title: spec.title),
          tintColor: Dot.accent),
        stopIntent: StopTaskAlarmIntent(alarm: id.uuidString),
        secondaryIntent: snooze == nil ? nil : SnoozeTaskAlarmIntent(alarm: id.uuidString),
        sound: .named(spec.sound))
      _ = try await manager.schedule(id: id, configuration: config)
    }

    /// The app's own (already translated) words, shown as they are.
    private static func words(_ text: String) -> LocalizedStringResource { "\(text)" }

    private static func load() -> [String: TaskAlarmSpec] {
      guard let data = DotStore.shared?.data(forKey: storeKey) else { return [:] }
      return (try? JSONDecoder().decode([String: TaskAlarmSpec].self, from: data)) ?? [:]
    }

    private static func save(_ specs: [String: TaskAlarmSpec]) {
      DotStore.shared?.set(try? JSONEncoder().encode(specs), forKey: storeKey)
    }
  }

  /// A task alarm's Stop: ends the ring, then opens Dottoday on the task's
  /// card. Recorded first, so a Stop on a locked phone still opens the card
  /// at the next unlock.
  @available(iOS 26.0, *)
  struct StopTaskAlarmIntent: LiveActivityIntent {
    static let title: LocalizedStringResource = "Stop"
    static let isDiscoverable = false
    static let supportedModes: IntentModes = [.background, .foreground(.deferred)]

    @Parameter(title: "Alarm")
    var alarm: String

    init() {}

    init(alarm: String) {
      self.alarm = alarm
    }

    func perform() async throws -> some IntentResult {
      TaskAlarms.stop(alarm)
      try await continueInForeground(alwaysConfirm: false)
      return .result()
    }
  }

  /// A task alarm's Snooze: runs in the app's process, even with the app
  /// closed.
  @available(iOS 26.0, *)
  struct SnoozeTaskAlarmIntent: LiveActivityIntent {
    static let title: LocalizedStringResource = "Snooze"
    static let isDiscoverable = false

    @Parameter(title: "Alarm")
    var alarm: String

    init() {}

    init(alarm: String) {
      self.alarm = alarm
    }

    func perform() async throws -> some IntentResult {
      await TaskAlarms.snooze(alarm)
      return .result()
    }
  }
#endif
