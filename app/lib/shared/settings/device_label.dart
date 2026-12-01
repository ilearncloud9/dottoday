import 'package:dottoday/core/l10n/l10n.dart';
import 'package:dottoday/domain/devices/device.dart';

/// "iPhone", "Android tablet", or "This iPhone" for [self].
String deviceLabel(AppLocalizations l10n, Device d, {String? self}) {
  final kind = deviceKind(l10n, d);
  return d.id == self ? l10n.deviceThis(kind) : kind;
}

/// "iPhone", "iPad", "Android phone", "Mac", "Web browser".
String deviceKind(AppLocalizations l10n, Device d) =>
    switch ((d.platform, d.form)) {
      (DevicePlatform.ios, DeviceForm.tablet) => l10n.deviceIpad,
      (DevicePlatform.ios, _) => l10n.deviceIphone,
      (DevicePlatform.android, DeviceForm.tablet) => l10n.deviceAndroidTablet,
      (DevicePlatform.android, _) => l10n.deviceAndroidPhone,
      (DevicePlatform.macos, _) => l10n.deviceMac,
      (DevicePlatform.web, _) => l10n.deviceWeb,
    };
