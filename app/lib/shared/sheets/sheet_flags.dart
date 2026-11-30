import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;

/// [flag]'s loaded value for a sheet (ED-513), or false before it loads or
/// outside a provider scope: a bare test app, where the sheet keeps
/// Flutter's own look. The app shell warms both sheet flags at start.
bool sheetFlag(
  BuildContext context,
  ProviderListenable<AsyncValue<bool>> flag,
) {
  final scope = context
      .findAncestorWidgetOfExactType<UncontrolledProviderScope>();
  return scope?.container.read<AsyncValue<bool>>(flag).value ?? false;
}
