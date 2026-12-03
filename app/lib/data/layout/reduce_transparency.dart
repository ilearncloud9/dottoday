import 'dart:async';

import 'package:dottoday/data/layout/reduce_transparency_stub.dart'
    if (dart.library.js_interop) 'package:dottoday/data/layout/reduce_transparency_web.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reduce_transparency.g.dart';

const _channel = MethodChannel('dottoday/reduce_transparency');

/// What the native side sends on its own, one stream per method; one
/// handler for the channel, so neither provider replaces the other's.
final _transparencyChanges = StreamController<bool>.broadcast();
final _contrastChanges = StreamController<bool>.broadcast();
var _listening = false;

void _listen() {
  if (_listening) return;
  _listening = true;
  _channel.setMethodCallHandler((call) async {
    switch (call.method) {
      case 'changed':
        _transparencyChanges.add(call.arguments as bool);
      case 'contrast':
        _contrastChanges.add(call.arguments as bool);
    }
  });
}

/// Whether floating glass should be solid (ED-248 C), which Flutter does
/// not report: Reduce Transparency, asked of iOS and macOS
/// (`ReduceTransparencyBridge.swift`) and of the browser; on Android, which
/// has no such setting, high-contrast text (`HighContrastBridge.kt`; box
/// 172). False in tests and when the native side is missing.
@Riverpod(keepAlive: true)
Stream<bool> reduceTransparency(Ref ref) async* {
  final browser = browserReducedTransparency();
  if (browser != null) {
    yield* browser;
    return;
  }
  final native = switch (defaultTargetPlatform) {
    TargetPlatform.iOS ||
    TargetPlatform.macOS ||
    TargetPlatform.android => true,
    _ => false,
  };
  final first = native ? await _ask('get') : null;
  yield first ?? false;
  if (first == null) return;
  _listen();
  yield* _transparencyChanges.stream;
}

/// The Mac's Increase Contrast (QA box 186, ED-536), which Flutter reports
/// on iOS but not on macOS: the app root sets `MediaQuery.highContrast`
/// from it, so `DotTheme` reads the stronger roles (ED-248 C) as on the
/// iPhone. False elsewhere, in tests and without the native side.
@Riverpod(keepAlive: true)
Stream<bool> macIncreaseContrast(Ref ref) async* {
  final mac = !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS;
  final first = mac ? await _ask('contrast') : null;
  yield first ?? false;
  if (first == null) return;
  _listen();
  yield* _contrastChanges.stream;
}

Future<bool?> _ask(String method) async {
  try {
    return await _channel.invokeMethod<bool>(method);
  } on MissingPluginException {
    return null;
  } on PlatformException {
    return null;
  }
}
