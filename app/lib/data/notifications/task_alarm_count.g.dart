// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_alarm_count.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Alerts of each active series, inherited by occurrences without their
/// own (`alerts` null, docs/05).

@ProviderFor(seriesAlerts)
final seriesAlertsProvider = SeriesAlertsProvider._();

/// Alerts of each active series, inherited by occurrences without their
/// own (`alerts` null, docs/05).

final class SeriesAlertsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, List<Alert>>>,
          Map<String, List<Alert>>,
          Stream<Map<String, List<Alert>>>
        >
    with
        $FutureModifier<Map<String, List<Alert>>>,
        $StreamProvider<Map<String, List<Alert>>> {
  /// Alerts of each active series, inherited by occurrences without their
  /// own (`alerts` null, docs/05).
  SeriesAlertsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'seriesAlertsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$seriesAlertsHash();

  @$internal
  @override
  $StreamProviderElement<Map<String, List<Alert>>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Map<String, List<Alert>>> create(Ref ref) {
    return seriesAlerts(ref);
  }
}

String _$seriesAlertsHash() => r'07445f7a30f3a7754330bbb734d262a0d6bfb8bd';

/// The alerts set to Alarm on tasks in the next [taskAlarmCountHorizon]
/// (ED-530): Settings › Reminders › Task alarms' "2 alerts ring", series
/// alerts included.

@ProviderFor(taskAlarmCount)
final taskAlarmCountProvider = TaskAlarmCountProvider._();

/// The alerts set to Alarm on tasks in the next [taskAlarmCountHorizon]
/// (ED-530): Settings › Reminders › Task alarms' "2 alerts ring", series
/// alerts included.

final class TaskAlarmCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  /// The alerts set to Alarm on tasks in the next [taskAlarmCountHorizon]
  /// (ED-530): Settings › Reminders › Task alarms' "2 alerts ring", series
  /// alerts included.
  TaskAlarmCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'taskAlarmCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$taskAlarmCountHash();

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    return taskAlarmCount(ref);
  }
}

String _$taskAlarmCountHash() => r'0cb23a8390ad5fca9a60e90b60a8ab48c3c3181a';
