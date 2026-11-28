// The theme picked in Settings › Appearance, kept in this browser so
// web/theme_boot.js paints the page to match before Flutter starts
// (handoff § G4-6: color-scheme before first paint). Only "light",
// "dark" or nothing (follow the system); no task data. Hand-written
// js_interop, as browser_storage_web.dart.
import 'dart:js_interop';

import 'package:dottoday/domain/entities/enums.dart';

@JS('localStorage')
external _LocalStorage? get _local;

extension type _LocalStorage._(JSObject _) implements JSObject {
  external void setItem(String key, String value);
  external void removeItem(String key);
}

/// The key web/theme_boot.js reads.
const _key = 'dottoday.theme';

/// Remembers [theme] for the next page load; storage that refuses is
/// skipped (the page then follows the system, as before).
void rememberFirstPaintTheme(ThemePreference? theme) {
  try {
    switch (theme) {
      case ThemePreference.light:
        _local?.setItem(_key, 'light');
      case ThemePreference.dark:
        _local?.setItem(_key, 'dark');
      case ThemePreference.system || null:
        _local?.removeItem(_key);
    }
  } on Object {
    // Private windows and blocked storage: nothing to remember.
  }
}
