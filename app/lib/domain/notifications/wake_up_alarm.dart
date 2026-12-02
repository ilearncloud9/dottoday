import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/domain/notifications/sound_catalogue.dart';
import 'package:dottoday/domain/notifications/sound_resolution.dart';
import 'package:dottoday/domain/notifications/wake_up_arc.dart';
import 'package:dottoday/domain/wake_up/mission.dart';

/// Snooze lengths Settings › Wake Up alarm offers, in minutes (15 §9).
const wakeUpSnoozeChoices = [5, 9, 10, 15];

/// Snooze limits on offer; 0 is "no limit" (15 §9).
const wakeUpSnoozeLimits = [1, 2, 3, 4, 5, 0];

/// Android's volume ramp on offer, in seconds; 0 starts at full (15 §9).
const wakeUpRampChoices = [0, 15, 30, 60];

/// The Wake Up Check's waits on offer, in minutes (15 §9: 5–30).
const wakeUpCheckChoices = [5, 10, 15, 20, 30];

/// How many cues "Vary the sound" rotates (15 §9: choose 2–6).
const wakeUpRotationMin = 2;
const wakeUpRotationMax = 6;

/// The Start sounds a varied Wake Up alarm rotates through: the user's
/// pick (`wakeUpRotationIds`), in catalogue order, unknown or non-Start
/// ids dropped; fewer than [wakeUpRotationMin] left falls back to the
/// calmest three ([defaultWakeUpRotationIds]).
///
/// ```dart
/// wakeUpRotation(const Settings()).map((s) => s.id);
/// // (start.bells, start.gentle, start.dawn_chorus)
/// ```
List<CatalogueSound> wakeUpRotation(Settings settings) =>
    soundRotation(settings.wakeUpRotationIds);

/// The Start sounds of [ids] a varied alarm rotates through (Wake Up's,
/// and task alarms', ED-530), as [wakeUpRotation] reads them.
List<CatalogueSound> soundRotation(List<String> ids) {
  List<CatalogueSound> of(List<String> ids) => [
    for (final s in soundCatalogue)
      if (s.category == SoundCategory.start && ids.contains(s.id)) s,
  ];
  final picked = of(ids);
  if (picked.length >= wakeUpRotationMin) {
    return picked.take(wakeUpRotationMax).toList();
  }
  return of(defaultWakeUpRotationIds);
}

/// The cue of [rotation] for the civil [date], the same all day.
CatalogueSound soundOfDay(List<CatalogueSound> rotation, DateTime date) {
  final day = DateTime.utc(date.year, date.month, date.day);
  final days = day.millisecondsSinceEpoch ~/ Duration.millisecondsPerDay;
  return rotation[days % rotation.length];
}

/// What the Wake Up alarm plays on the civil [date] (15 W1 "Sound
/// rotation"): `wakeUpSoundId`, else the Start sound; with
/// `wakeUpVarySound` on, one cue of [wakeUpRotation] per day in turn, so
/// a given date always gets the same cue.
///
/// ```dart
/// wakeUpSound(const Settings(wakeUpSoundId: 'start.bells'), DateTime(2026, 11, 2));
/// // start.bells
/// ```
CatalogueSound wakeUpSound(Settings settings, DateTime date) {
  final base = resolveStartSound(
    settings.wakeUpSoundId ?? settings.startSoundId,
  );
  if (!settings.wakeUpVarySound) return base;
  return soundOfDay(wakeUpRotation(settings), date);
}

/// One Wake Up alarm handed to the OS through `AlarmGateway.sync` (docs/15
/// W1b): its own text, because the ringing screen shows it with the app
/// closed.
final class WakeUpAlarm {
  const WakeUpAlarm({
    required this.id,
    required this.fireAtUtc,
    required this.sound,
    required this.title,
    required this.body,
    required this.stopLabel,
    required this.snoozeLabel,
    this.snoozeMinutes = 0,
    this.snoozeLimit = 0,
    this.rampSeconds = 0,
    this.minimal = false,
    this.check,
    this.mission,
    this.arcs = const [],
  });

  /// `wakeup:<yyyy-mm-dd>` (the civil day), or [testId].
  final String id;
  final DateTime fireAtUtc;
  final CatalogueSound sound;

  /// "Wake Up", and what the day starts with.
  final String title;
  final String body;

  /// "I'm up" and "Snooze".
  final String stopLabel;
  final String snoozeLabel;

  /// 0 hides Snooze.
  final int snoozeMinutes;

  /// Snoozes before Snooze goes away; 0 = no limit.
  final int snoozeLimit;

  /// Android only: seconds from a low volume to the alarm stream's own.
  final int rampSeconds;

  /// Minimal mode's ringing screen (15 §10): one big "I'm up".
  final bool minimal;

  /// The Wake Up Check the OS arms when "I'm up" stops this alarm (15 W3),
  /// or null when it is off or the day has no dot to start.
  final WakeUpCheck? check;

  /// This morning's mission (15 §8), or null: "I'm up" then silences the
  /// ring and opens it, re-ringing each minute until an exit.
  final MissionPlan? mission;

  /// The day's dots round the ringing screen's day dot (E-R2-19-B); none
  /// leaves only the track and the sun at Wake Up (ED-459).
  final List<WakeUpArc> arcs;

  /// This alarm with [plan] as its mission.
  WakeUpAlarm withMission(MissionPlan? plan) => _copy(plan, arcs);

  /// This alarm with the day's dots as [dots].
  WakeUpAlarm withArcs(List<WakeUpArc> dots) => _copy(mission, dots);

  WakeUpAlarm _copy(MissionPlan? plan, List<WakeUpArc> dots) => WakeUpAlarm(
    id: id,
    fireAtUtc: fireAtUtc,
    sound: sound,
    title: title,
    body: body,
    stopLabel: stopLabel,
    snoozeLabel: snoozeLabel,
    snoozeMinutes: snoozeMinutes,
    snoozeLimit: snoozeLimit,
    rampSeconds: rampSeconds,
    minimal: minimal,
    check: check,
    mission: plan,
    arcs: dots,
  );

  /// The test alarm's id: `sync` never disarms it.
  static const testId = 'wakeup:test';

  @override
  bool operator ==(Object other) =>
      other is WakeUpAlarm &&
      other.id == id &&
      other.fireAtUtc == fireAtUtc &&
      other.sound == sound &&
      other.title == title &&
      other.body == body &&
      other.stopLabel == stopLabel &&
      other.snoozeLabel == snoozeLabel &&
      other.snoozeMinutes == snoozeMinutes &&
      other.snoozeLimit == snoozeLimit &&
      other.rampSeconds == rampSeconds &&
      other.minimal == minimal &&
      other.check == check &&
      other.mission == mission &&
      _sameArcs(other.arcs);

  bool _sameArcs(List<WakeUpArc> other) {
    if (other.length != arcs.length) return false;
    for (var i = 0; i < arcs.length; i++) {
      if (other[i] != arcs[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(
    id,
    fireAtUtc,
    sound,
    title,
    body,
    stopLabel,
    snoozeLabel,
    snoozeMinutes,
    snoozeLimit,
    rampSeconds,
    minimal,
    check,
    mission,
    Object.hashAll(arcs),
  );

  @override
  String toString() => 'WakeUpAlarm($id, $fireAtUtc)';
}

/// The Wake Up Check (docs/15 W3): [minutes] after "I'm up", while
/// nothing has started, one nudge that starts [occurrenceId] in Focus.
/// The OS side arms it at the stop, so it reaches a phone put back down;
/// a start in the app calls it off (`AlarmGateway.sync`'s started days).
final class WakeUpCheck {
  const WakeUpCheck({
    required this.minutes,
    required this.occurrenceId,
    required this.title,
    required this.body,
    required this.startLabel,
    this.loud = false,
  });

  final int minutes;
  final String occurrenceId;

  /// "Just Lay out clothes · 2 min?" or "Start Run?".
  final String title;
  final String body;
  final String startLabel;

  /// Rings like the alarm (once, no snooze) instead of a gentle ping.
  final bool loud;

  @override
  bool operator ==(Object other) =>
      other is WakeUpCheck &&
      other.minutes == minutes &&
      other.occurrenceId == occurrenceId &&
      other.title == title &&
      other.body == body &&
      other.startLabel == startLabel &&
      other.loud == loud;

  @override
  int get hashCode =>
      Object.hash(minutes, occurrenceId, title, body, startLabel, loud);
}
