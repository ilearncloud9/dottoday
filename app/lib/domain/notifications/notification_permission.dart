/// Whether the OS lets Dottoday post notifications (docs/03 §3.8).
enum PermissionState { granted, denied, notAsked }

/// The OS notification permission (docs/09 M3f.8); the platform
/// implementations land with the scheduler in M5.1 / M5.3.
abstract interface class NotificationPermission {
  Future<PermissionState> status();

  /// Asks the OS (once; afterwards only Settings can change it).
  Future<PermissionState> request();

  /// Opens the system settings for Dottoday; false where that can't be
  /// done, so the UI says where to go instead.
  Future<bool> openSettings();
}

/// "Allow" wherever notifications read as off: asks the OS first, then
/// opens the settings page if they are still off. Returns false where no
/// page can be opened, so the UI says where to go.
///
/// Asking first matters on Apple platforms: iOS and macOS list Dottoday
/// under Notifications only once it has asked, and the app's own "asked"
/// note can be wrong (an iPhone with no Notifications row, 2026-12-02).
/// Where the OS has already had its answer, asking shows nothing.
///
/// ```dart
/// await allowNotifications(permission); // the prompt, or the settings
/// ```
Future<bool> allowNotifications(NotificationPermission permission) async {
  if (await permission.request() == PermissionState.granted) return true;
  return permission.openSettings();
}
