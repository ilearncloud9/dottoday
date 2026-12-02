// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_alarm_count.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The alerts set to Alarm on tasks in the next [taskAlarmCountHorizon]
/// (ED-530): Settings › Reminders › Task alarms' "2 alerts ring".

@ProviderFor(taskAlarmCount)
final taskAlarmCountProvider = TaskAlarmCountProvider._();

/// The alerts set to Alarm on tasks in the next [taskAlarmCountHorizon]
/// (ED-530): Settings › Reminders › Task alarms' "2 alerts ring".

final class TaskAlarmCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  /// The alerts set to Alarm on tasks in the next [taskAlarmCountHorizon]
  /// (ED-530): Settings › Reminders › Task alarms' "2 alerts ring".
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

String _$taskAlarmCountHash() => r'f10615a974e02c22057c5fcdfc2f9e003ffcc07e';
