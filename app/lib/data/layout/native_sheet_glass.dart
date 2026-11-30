import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'native_sheet_glass.g.dart';

/// Whether iOS's own glass can sit behind a pull-up sheet (ED-513): the
/// app registers `dottoday/sheet_glass` (ios/Runner/SheetGlass.swift).
/// Tests, the web and Android answer false and keep Flutter's own blur
/// or Android's solid sheet.
@Riverpod(keepAlive: true)
Future<bool> nativeSheetGlass(Ref ref) async {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.iOS) return false;
  try {
    return await const MethodChannel(
          'dottoday/sheet_glass',
        ).invokeMethod<bool>('available') ??
        false;
  } on PlatformException {
    return false;
  } on MissingPluginException {
    return false;
  }
}
