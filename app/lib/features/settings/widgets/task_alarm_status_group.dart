import 'dart:async';

import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/core/theme/dot_theme.dart';
import 'package:dottoday/domain/notifications/alarm_capabilities.dart';
import 'package:dottoday/shared/pickers/alerts/task_alarm.dart';
import 'package:dottoday/shared/settings/settings_group.dart';
import 'package:flutter/material.dart';

/// The Task alarms page's card at the top (M21.4): what keeps alerts set
/// to Alarm from ringing, with Allow on this device or where to fix it;
/// nothing while they can ring. Read again after Allow and on resume.
class TaskAlarmStatusGroup extends StatefulWidget {
  const TaskAlarmStatusGroup({super.key});

  @override
  State<TaskAlarmStatusGroup> createState() => _TaskAlarmStatusGroupState();
}

// Leaf state: the OS may change what is allowed while the page is away.
class _TaskAlarmStatusGroupState extends State<TaskAlarmStatusGroup>
    with WidgetsBindingObserver {
  Future<AlarmRingLine?>? _line;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _line ??= alarmRingLine(context);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _reread();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _reread() {
    if (!mounted) return;
    final line = alarmRingLine(context);
    setState(() {
      _line = line;
    });
  }

  Future<void> _allow(AlarmBlocker blocker) async {
    await fixTaskAlarmBlocker(context, blocker);
    _reread();
  }

  @override
  Widget build(BuildContext context) {
    final t = DotTheme.of(context);
    final l10n = context.l10n;
    return FutureBuilder<AlarmRingLine?>(
      future: _line,
      builder: (context, snap) {
        final line = snap.data;
        final text = line == null ? null : taskAlarmsBlockedText(l10n, line);
        if (text == null) return const SizedBox.shrink();
        return SettingsGroup(
          caption: '',
          children: [
            SettingsRow(
              glyph: DotGlyphs.warning,
              tint: t.tasks[TaskColor.amber].ink,
              title: text,
              below: switch (line) {
                RingsHereBlocked(:final blocker) => TextButton(
                  onPressed: () => unawaited(_allow(blocker)),
                  child: Text(l10n.healthFixAllow),
                ),
                _ => null,
              },
            ),
          ],
        );
      },
    );
  }
}
