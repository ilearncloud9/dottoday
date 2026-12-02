import 'package:dottoday/domain/entities/alert.dart';
import 'package:dottoday/domain/entities/enums.dart';
import 'package:dottoday/domain/entities/task_color_keys.gen.dart';
import 'package:dottoday/domain/entities/utc_millis_converter.dart';
import 'package:dottoday/domain/time/duration_presets.dart';
import 'package:dottoday/domain/wake_up/one_thing.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings.freezed.dart';
part 'settings.g.dart';

/// A wall-clock window `HH:mm`–`HH:mm` (24 h, local to the profile zone).
///
/// `end` before `start` wraps past midnight (e.g. quiet hours 22:00–07:00).
@freezed
abstract class TimeWindow with _$TimeWindow {
  const factory TimeWindow({required String start, required String end}) =
      _TimeWindow;

  factory TimeWindow.fromJson(Map<String, Object?> json) =>
      _$TimeWindowFromJson(json);
}

/// The calmest Start sounds (docs/12 §2.3): Gentle and Soft bells by name,
/// Dawn chorus fading in over 10 s — the default "Vary the sound" set.
const defaultWakeUpRotationIds = [
  'start.gentle',
  'start.bells',
  'start.dawn_chorus',
];

/// User preferences, persisted as `profiles.settings` (docs/05 "Settings
/// JSON"). Defaults equal the documented example, except [quietHours]: null
/// means off, so it defaults to off (a non-null default would make a stored
/// `null` decode back to "on").
@freezed
abstract class Settings with _$Settings {
  @JsonSerializable(explicitToJson: true)
  const factory Settings({
    @Default(<Weekday, TimeWindow>{}) Map<Weekday, TimeWindow> dayBoundaries,
    @Default(5) int snapMinutes,
    @Default(ShiftFollowersPolicy.ask) ShiftFollowersPolicy shiftFollowers,
    @Default(false) bool includeCalendarInShift,
    @Default(30) int defaultDurationMin,
    @Default(defaultDurationPresets) List<int> durationPresets,
    @Default(<Alert>[Alert(kind: AlertKind.before, offsetMin: 10)])
    List<Alert> defaultAlerts,
    TimeWindow? quietHours,
    // Settings › Reminders (docs/02 F6.2, F6.6, M8.4d): the weekdays with a
    // day-start summary at Wake Up (none = off) and the default sound of
    // task reminders (docs/12 §3: a sound id, "system" for the OS sound,
    // "none" for silent; null = the Dot tone — the v8 migration wrote
    // "system" for every profile that had null, which then meant the OS
    // sound, so no one's reminders changed).
    @Default(<Weekday>{}) Set<Weekday> daySummaryDays,
    String? reminderSound,
    // The alarm-loud tier's sound (D2) and the Done sound (D4), docs/12;
    // whether the app itself plays sounds (previews excepted, §2.6) and its
    // haptic taps (a missing key reads as on, as before the switch).
    @Default('dot_alarm') String startSoundId,
    @Default('done.swift') String doneSoundId,
    @Default(true) bool inAppSoundsEnabled,
    @Default(true) bool inAppHapticsEnabled,
    bool? use24h,
    @Default(1) int firstDayOfWeek,
    @Default(ThemePreference.system) ThemePreference theme,
    @Default(defaultAccentKey) String accent,
    bool? reduceMotion,
    // Settings › Planning / Reminders (M3d.2, `A-ios-settings`).
    @Default(true) bool showFreeTime,
    @Default(true) bool runningLateNudge,
    @Default(false) bool rollUnfinished,
    // The Wind Down reminder. Stored as `bedtimeReminder` until schema 11
    // and Supabase 0011 moved it (owner, 2026-11-01: Wind Down everywhere).
    @Default(true) bool windDownReminder,
    // The days each schedule's Wind Down reminder fires (ED-448, M20.7
    // part 4b: "Reminders on these days"). A missing key reads as every
    // day, as before.
    @Default(allWeekdays) Set<Weekday> windDownReminderDays,
    // Settings › Day shape › Wake Up alarm (docs/15 W1, M17.1): the Wake Up
    // time rings like an alarm on phones. A missing key reads as off, so an
    // upgrade rings nothing new (15 §11); onboarding offers it on.
    @Default(false) bool wakeUpAlarm,
    // The days the alarm rings (ED-448, M20.7 part 4b: each schedule's
    // "Ring on these days"); other days keep Wake Up as a normal reminder.
    // A missing key reads as every day, as before.
    @Default(allWeekdays) Set<Weekday> wakeUpAlarmDays,
    // "Alarm sounds on" (ED-084, docs/15 §9a): the one device (its
    // `devices.id`) that arms Wake Up. Null until one is chosen: every
    // phone then rings as before, and the first one to sync with the alarm
    // on claims it, so an upgrade silences nobody.
    String? alarmDeviceId,
    // Settings › Reminders › Task alarms (ED-526): off, every alert set to
    // Alarm arrives as a notification and the choices are kept.
    @Default(true) bool taskAlarms,
    // The task alarm explainer was seen and accepted (ED-526): later
    // alarms are set without it.
    @Default(false) bool taskAlarmsExplained,
    // Settings › Reminders › Task alarms (ED-530): their sound (null = the
    // Wake Up sound, varied with it), a cue of their own each day, and
    // Snooze's length in minutes.
    String? taskAlarmSoundId,
    @Default(false) bool taskAlarmVarySound,
    @Default(defaultWakeUpRotationIds) List<String> taskAlarmRotationIds,
    @Default(5) int taskAlarmSnoozeMin,
    // Settings › Wake Up alarm (15 §9, M17.2): its sound (null = the Start
    // sound), a different start-tier cue each day, Android's volume ramp,
    // and snooze (length in minutes; limit 0 = no limit).
    String? wakeUpSoundId,
    @Default(false) bool wakeUpVarySound,
    // The cues "Vary the sound" rotates through (15 §9: the user picks
    // 2–6; owner 2026-11-01: by default the three calmest Start sounds).
    @Default(defaultWakeUpRotationIds) List<String> wakeUpRotationIds,
    @Default(30) int wakeUpRampSec,
    @Default(true) bool wakeUpSnooze,
    @Default(9) int wakeUpSnoozeMin,
    @Default(3) int wakeUpSnoozeMax,
    // The Wake Up card (15 §5, §9, M17.3). Null follows `wakeUpAlarm`, so
    // nothing new opens until the user says yes to Wake Up once (15 §11);
    // a switch flip stores the choice. Then: open on the first launch after
    // Wake Up, its chips, and the late-start offer past N minutes.
    bool? wakeUpCard,
    @Default(true) bool wakeUpCardOnOpen,
    @Default(true) bool wakeUpCardCalendar,
    @Default(true) bool wakeUpCardInbox,
    @Default(true) bool wakeUpLateOffer,
    @Default(10) int wakeUpLateMin,
    // The Wake Up Check (15 W3, M17.4): one nudge N minutes after "I'm up"
    // while nothing has started; a gentle ping unless set to ring.
    @Default(true) bool wakeUpCheck,
    @Default(10) int wakeUpCheckMin,
    @Default(false) bool wakeUpCheckLoud,
    // "Start <dot>?" (15 §11, A0 dot-start input of StartEscalation): one
    // gentle ping when a dot without steps hasn't started 10 min in. Off by
    // default, so nothing rings differently until the user says yes.
    @Default(false) bool startNudge,
    // The night (15 W4, W6, M17.5): a sleep target in minutes (null = off;
    // a new account starts at 8 h from onboarding) makes Wind Down follow
    // tomorrow's Wake Up; the night shows on the day dot; and the one-time
    // sleep offer in the Wind Down review, once answered, never returns.
    int? sleepTargetMin,
    @Default(true) bool showNightArc,
    @Default(false) bool sleepOfferAnswered,
    // The learned offer (15 §7b): "You usually get up ~12 min after Wake
    // Up. Move Wind Down 15 min earlier?" Its switch, and when it was last
    // answered: never again inside 30 days.
    @Default(true) bool windDownLearnOffer,
    @UtcMillisConverter() DateTime? windDownLearnOfferAt,
    // Missions (15 §8, M17.7): which mornings ask for one (off by default),
    // the chosen days, the mission and Walk's steps, a backup for mornings
    // the mission can't run, and the once-only offer to turn them off.
    @Default(MissionMode.off) MissionMode missionMode,
    @Default([Weekday.mon, Weekday.tue, Weekday.wed, Weekday.thu, Weekday.fri])
    List<Weekday> missionDays,
    @Default(MissionKind.standUp) MissionKind missionKind,
    @Default(20) int missionSteps,
    MissionKind? missionBackup,
    @Default(true) bool missionSkipOffer,
    @Default(false) bool missionOffOfferAnswered,
    // "Make sure I'm up" (15 §8 rule 5, M17.7c): each flag is one morning.
    // The Wind Down review's toggle stores the morning's date (it clears
    // itself once that day comes); the task sheet's switch stores the
    // occurrence, and its morning is the one it starts the day of.
    String? missionFlagDate,
    @Default(<String>[]) List<String> missionFlagIds,
    // Today's one thing (15 §8, M17.7b): picked by the mission or from
    // Today, one a day, cleared by its date.
    OneThing? oneThing,
    // The once-a-day "Plan your inbox" card (docs/02 F3.3): off by default.
    @Default(false) bool inboxNudge,
    // Settings › Calendars › Travel time (M7.5, R-17): off until chosen
    // (docs/02 F5 "if the user enables it").
    @Default(false) bool suggestTravelTime,
    @Default(15) int travelTimeMin,
    // Settings › Learning › Energy suggestions (11 C4, docs/13 §3): null
    // is off — reaching 20 finished high-energy tasks makes the switch
    // available, never on; true is the user's choice (M13.5: was on).
    bool? energySuggestions,
    // Low-energy mode (11 D2, M12.2): on until this instant — the next
    // Wake Up when it was switched on — so it ends by itself everywhere.
    @UtcMillisConverter() DateTime? lowEnergyUntil,
    // Minimal or full layout (docs/14 §6, M16). A missing key reads as full,
    // so an upgrade changes no one's app; onboarding step 0 picks it for a
    // new install (minimal preselected).
    @Default(UiLayout.full) UiLayout uiLayout,
    // The web's single-key shortcuts (ED-095: 1–4, n, t, [ ], / …), which
    // WCAG 2.1.4 lets the user turn off (Settings › General, web only).
    @Default(true) bool webSingleKeys,
  }) = _Settings;

  const Settings._();

  factory Settings.fromJson(Map<String, Object?> json) =>
      _$SettingsFromJson(json);

  /// Allowed `snapMinutes` (mirrors `validate_settings()` in 0001_init.sql).
  static const snapChoices = {1, 5, 10, 15};

  /// Allowed `travelTimeMin`, the buffer suggested before an event with a
  /// place (M7.5); all within the 0–180 travel buffer range (docs/02).
  static const travelChoices = [5, 10, 15, 20, 30, 45, 60, 90, 120];

  /// Suggested window when the user turns quiet hours on.
  static const suggestedQuietHours = TimeWindow(start: '22:00', end: '07:00');

  /// Day used when a weekday has no entry in [dayBoundaries] (docs/05).
  static const defaultDayBoundary = TimeWindow(start: '07:00', end: '22:00');

  /// The day window for [day], falling back to [defaultDayBoundary].
  TimeWindow boundaryFor(Weekday day) =>
      dayBoundaries[day] ?? defaultDayBoundary;
}

/// One per auth user (docs/05 `profiles`). [tzId] is the user's home IANA
/// zone; [settings] are their preferences.
@freezed
abstract class Profile with _$Profile {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Profile({
    required String id,
    String? displayName,
    @Default('UTC') String tzId,
    @Default('en') String locale,
    @Default(Settings()) Settings settings,

    /// The account's own colours, the colour picker's "Your colours" row
    /// (ED-220): at most [maxYourColours] `#RRGGBB`, newest first.
    @Default(<String>[]) List<String> yourColours,

    /// A custom accent's `#RRGGBB` (ED-220); null uses `settings.accent`.
    String? accentHex,
    @UtcMillisConverter() required DateTime createdAt,
    @UtcMillisConverter() required DateTime updatedAt,
  }) = _Profile;

  factory Profile.fromJson(Map<String, Object?> json) =>
      _$ProfileFromJson(json);

  /// How many custom colours an account keeps (server 0017).
  static const maxYourColours = 24;
}
