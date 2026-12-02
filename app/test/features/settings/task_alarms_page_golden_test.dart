// Goldens are baselined on macOS; CI runs them on a macOS runner (docs/09 M0.8).
@Tags(['golden'])
library;

import 'dart:async';

import 'package:dottoday/core/env/env.dart';
import 'package:dottoday/core/env/env_provider.dart';
import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/domain/devices/device.dart';
import 'package:dottoday/domain/entities/alert.dart';
import 'package:dottoday/domain/entities/enums.dart';
import 'package:dottoday/domain/entities/settings.dart';
import 'package:dottoday/domain/notifications/alarm_capabilities.dart';
import 'package:dottoday/features/settings/pages/task_alarms_page.dart';
import 'package:dottoday/features/settings/wake_wind/vary_sound_page.dart';
import 'package:dottoday/shared/pickers/alerts/task_alarm.dart';
import 'package:dottoday/shared/sheets/app_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart' hide Device;
import 'package:timezone/data/latest.dart' as tz_data;

import '../../domain/fixtures.dart';
import '../../support/dot_golden.dart';
import '../../support/timeline_fakes.dart';

// Settings › Reminders › Task alarms (ED-526 step 4, ED-530), its Vary
// the sound, and the explainer an iPhone on iOS 16–25 sees.

final _now = DateTime.utc(2026, 10, 21, 9);

List<Override> _overrides(
  Settings settings, {
  AlarmCapabilities caps = const AlarmCapabilities(AlarmTier.alarm),
}) => [
  ...timelineOverrides(
    now: _now,
    wakeUpAlarm: caps,
    profile: testProfile(settings: settings.copyWith(alarmDeviceId: 'self')),
    occurrences: FakeOccurrenceRepository([
      for (final (i, alarm) in [true, true, false].indexed)
        occurrenceFixture().copyWith(
          id: '01928c3e-0000-7000-8000-0000000000c$i',
          userId: testUserId,
          startUtc: _now.add(Duration(hours: i + 1)),
          tzId: 'UTC',
          alerts: [Alert(kind: AlertKind.atStart, alarm: alarm)],
        ),
    ]),
    devices: [
      Device(
        id: 'self',
        userId: testUserId,
        platform: DevicePlatform.ios,
        form: DeviceForm.phone,
        canRing: true,
        alarmOn: true,
        rings: true,
        armedWakeUtc: DateTime.utc(2026, 10, 22, 5),
        lastSeenUtc: DateTime.utc(2026, 10, 21, 8),
      ),
    ],
  ),
  envProvider.overrideWithValue(
    Env(
      supabaseUrl: Uri.parse('https://example.supabase.co'),
      supabaseAnonKey: 'anon',
    ),
  ),
];

void main() {
  setUpAll(loadAppFonts);
  setUpAll(tz_data.initializeTimeZones);
  // The approved page: on, two alerts ring, Same as Wake Up, 5 min.
  goldenMatrix(
    'settings_task_alarms',
    height: 900,
    a11yVariants: true,
    overrides: _overrides(const Settings(startSoundId: 'start.sunrise')),
    build: (_) => const TaskAlarmsPage(),
  );
  // Alarms off for Dottoday: the card at the top with Allow (M21.4).
  goldenMatrix(
    'settings_task_alarms_blocked',
    height: 1000,
    widths: const {'compact'},
    overrides: _overrides(
      const Settings(startSoundId: 'start.sunrise'),
      caps: const AlarmCapabilities(AlarmTier.timeSensitive, [
        AlarmBlocker.alarmsDenied,
      ]),
    ),
    build: (_) => const TaskAlarmsPage(),
  );
  // A second iPhone, before iOS asks (M21.4).
  goldenMatrix(
    'task_alarm_device_ask',
    height: 700,
    widths: const {'compact'},
    act: (tester) => tester.tap(find.text('open')),
    build: (_) => Builder(
      builder: (context) => Center(
        child: TextButton(
          onPressed: () => unawaited(
            showAppSheet<bool>(
              context: context,
              title: context.l10n.taskAlarmDeviceTitle(
                context.l10n.deviceIphone,
              ),
              builder: (_) => const TaskAlarmDeviceAsk(),
            ),
          ),
          child: const Text('open'), // l10n-ignore: test fixture
        ),
      ),
    ),
  );
  goldenMatrix(
    'settings_task_alarms_off',
    height: 700,
    widths: const {'compact'},
    overrides: _overrides(const Settings(taskAlarms: false)),
    build: (_) => const TaskAlarmsPage(),
  );
  goldenMatrix(
    'settings_task_alarm_vary',
    height: 1200,
    widths: const {'compact'},
    overrides: _overrides(const Settings(taskAlarmVarySound: true)),
    build: (_) => const VarySoundPage(tasks: true),
  );
  // As the ED-526 board draws it for iOS 16–25.
  goldenMatrix(
    'task_alarm_explain_loud',
    height: 700,
    widths: const {'compact'},
    act: (tester) => tester.tap(find.text('open')),
    build: (_) => Builder(
      builder: (context) => Center(
        child: TextButton(
          onPressed: () => unawaited(
            showAppSheet<bool>(
              context: context,
              title: context.l10n.taskAlarmLoudTitle,
              builder: (_) =>
                  const TaskAlarmExplain(line: RingsHere(loud: true)),
            ),
          ),
          child: const Text('open'), // l10n-ignore: test fixture
        ),
      ),
    ),
  );
  // The board's Android explainer (ED-526, M21.4 part 4).
  goldenMatrix(
    'task_alarm_explain_android',
    height: 700,
    widths: const {'compact'},
    act: (tester) => tester.tap(find.text('open')),
    build: (_) => Builder(
      builder: (context) => Theme(
        data: Theme.of(context).copyWith(platform: TargetPlatform.android),
        child: Builder(
          builder: (context) => Center(
            child: TextButton(
              onPressed: () => unawaited(
                showAppSheet<bool>(
                  context: context,
                  title: context.l10n.taskAlarmExplainTitle,
                  builder: (_) => Theme(
                    data: Theme.of(
                      context,
                    ).copyWith(platform: TargetPlatform.android),
                    child: const TaskAlarmExplain(line: RingsHere()),
                  ),
                ),
              ),
              child: const Text('open'), // l10n-ignore: test fixture
            ),
          ),
        ),
      ),
    ),
  );
}
