/// Route paths and typed location builders (docs/09 M0.5).
///
/// Build locations with these helpers instead of concatenating strings:
/// ```dart
/// context.go(AppRoutes.day(DateTime(2026, 10, 20))); // '/day/2026-10-20'
/// ```
abstract final class AppRoutes {
  /// Minimal's Now (ED-066, ED-068; M19.6).
  static const now = '/now';
  static const today = '/today';
  static const inbox = '/inbox';
  static const week = '/week';
  static const month = '/month';
  static const search = '/search';

  /// Minimal's Calendar place on wide windows: the month (ED-068).
  static const calendar = '/calendar';
  static const settings = '/settings';

  /// Not a screen: opens Quick Add over Today (`dottoday://add`, the
  /// Add task shortcut and controls, docs/09 M9.2c).
  static const add = '/add';

  /// The Wake Up card, full screen over Today (docs/15 §5, M17.3).
  static const wakeUp = '/wake-up';

  /// Today's Wind Down review, from the Wind Down notification (15 W6).
  static const review = '/review';

  /// A morning's mission, from "I'm up" on a mission morning (docs/15
  /// §8): `/wake-up/mission/<yyyy-MM-dd>/<kind>`.
  static const missionPattern = '/wake-up/mission/:date/:kind';

  /// The mission names a mission location may carry (`MissionKind`'s;
  /// a test keeps them equal).
  static const missionKinds = {
    'standUp',
    'walk',
    'light',
    'breathe',
    'catchDot',
    'oneThing',
  };

  static const dayPattern = '/day/:date';

  /// The Workspace's 3 days around a date (ED-333): `/3-days/<date>`.
  static const threeDaysPattern = '/3-days/:date';
  static const taskPattern = '/task/:id';

  /// Week or Month opening on a date or month (ED-097): `/week/<date>`,
  /// `/month/<yyyy-MM>`.
  static const weekDatePattern = '/week/:date';
  static const monthPattern = '/month/:month';

  /// The query key a view's address opens a task with (ED-097 D2).
  static const taskKey = 'task';

  /// [location] with task [id] open over it: `/today?task=<id>`.
  static String withTask(String location, String id) =>
      Uri.parse(location).replace(queryParameters: {taskKey: id}).toString();

  /// The task [uri] has open, if any.
  static String? taskOf(Uri uri) => uri.queryParameters[taskKey];

  /// [uri] without its open task: the view under it.
  /// (Only `task` passes the link guard, so the path is the whole view.)
  static String withoutTask(Uri uri) => uri.path;

  /// Location for the week around [date].
  static String weekOf(DateTime date) => '/week/${formatRouteDate(date)}';

  /// Location for [month]'s calendar (its year and month).
  static String monthOf(DateTime month) =>
      '/month/${formatRouteDate(month).substring(0, 7)}';

  /// Focus on a dot, full screen on phones (docs/09 M10.5).
  static const focusPattern = '/focus/:id';

  /// Location for the calendar date of [date] (its y/m/d fields as given).
  static String day(DateTime date) => '/day/${formatRouteDate(date)}';

  /// Location for the Workspace's 3 days around [date] (ED-333).
  static String threeDays(DateTime date) => '/3-days/${formatRouteDate(date)}';

  /// Location for the task with [id] (a UUID v7).
  static String task(String id) => '/task/$id';

  /// Location for Focus on the task with [id] (a UUID v7).
  static String focus(String id) => '/focus/$id';

  /// Location for the [kind] mission on the morning of [date].
  static String mission(String date, String kind) =>
      '/wake-up/mission/$date/$kind';

  /// Location for a Settings sub-page (docs/09 M3f.7).
  static String settingsPage(SettingsPage page) => '$settings/${page.name}';
}

/// Settings sub-pages, each at `/settings/<name>` (docs/09 M3f.7).
enum SettingsPage {
  account,

  /// The six groups of the Settings root (ED-081, E-Phones; M20.7 part 1).
  yourDay,
  planning,
  reminders,
  appearance,
  dataPrivacy,
  helpAbout,

  /// Your day › Wake Up and Wind Down (ED-084) and Learn my day.
  wakeWindDown,
  learning,

  /// Reminders › Notification health (M6.5.8).
  notifications,

  /// Reminders › Sounds (docs/12 §6).
  sounds,

  /// Wake Up and Wind Down › Wake Up options: the Morning card and the
  /// start check (E-R2-32, ED-337; How it works, E-R2-38, ED-344).
  wakeUp,

  /// Wake Up and Wind Down › Missions (E-R2-28, ED-331).
  missions,

  /// Wake Up and Wind Down › Alarm sounds on (E-Phones, ED-084).
  alarmDevice,

  /// Wake Up and Wind Down › Vary the sound (docs/15 §9; owner 2026-11-24).
  varySound,

  /// Reminders › Task alarms (ED-530) and its Vary the sound.
  taskAlarms,
  taskAlarmVary,
  calendars,

  /// Routines (11 C2, M11.4), also from Today ⋯ and Add.
  routines,
  export,
  help,
  privacy,
  about,

  /// About › What's new: every release's notes (M8.2, R-19).
  changelog,

  /// Siri & Shortcuts (M14.3, iPhone only: listed only where Siri runs).
  siri,

  /// Minimal Settings › Everything else… (docs/14 §4): the full tree.
  everything;

  /// The page called [name], or null (an unknown deep link).
  static SettingsPage? byName(String name) =>
      values.where((p) => p.name == name).firstOrNull;
}

final _datePattern = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');

/// Formats the y/m/d fields of [date] as `yyyy-MM-dd`.
String formatRouteDate(DateTime date) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${date.year.toString().padLeft(4, '0')}-${two(date.month)}-'
      '${two(date.day)}';
}

/// Parses a `yyyy-MM-dd` route segment into a local calendar date
/// (`DateTime(y, m, d)`), the form `todayDateProvider` and the timeline
/// compare with `==`.
///
/// Returns null for malformed or non-existent dates (`2026-02-30`).
DateTime? parseRouteDate(String raw) {
  final m = _datePattern.firstMatch(raw);
  if (m == null) return null;
  final (y, mo, d) = (int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!));
  final date = DateTime(y, mo, d);
  final roundTrips = date.year == y && date.month == mo && date.day == d;
  return roundTrips ? date : null;
}

final _monthPattern = RegExp(r'^(\d{4})-(\d{2})$');

/// Parses a `yyyy-MM` route segment into the month's first day, or null.
DateTime? parseRouteMonth(String raw) {
  final m = _monthPattern.firstMatch(raw);
  if (m == null) return null;
  final (y, mo) = (int.parse(m[1]!), int.parse(m[2]!));
  return mo >= 1 && mo <= 12 ? DateTime(y, mo) : null;
}
