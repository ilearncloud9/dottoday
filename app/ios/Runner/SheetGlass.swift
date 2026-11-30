import Flutter
import UIKit

/// The floating pull-up sheet's material (ED-513): iOS's own glass behind
/// the sheet's Flutter content, as Structured's sheets draw it. Flutter
/// embeds `dottoday/sheet_glass` as the sheet's background and paints its
/// tint and content over it (lib/shared/sheets/sheet_glass.dart).
///
/// iOS 26 and later draw Liquid Glass (`UIGlassEffect`); iOS 16–25 the
/// system's thick material. The view's own corners shape the glass: a
/// Flutter clip around a platform view masks it, and a masked effect view
/// stops sampling what is behind it. Reduce Transparency is the system's:
/// the effect turns solid by itself, and Flutter paints the sheet solid.
///
/// `available` on the same channel answers whether this view exists, so
/// tests and other platforms keep Flutter's own blur.
final class SheetGlassFactory: NSObject, FlutterPlatformViewFactory {
  private static var channel: FlutterMethodChannel?

  static func register(_ registrar: FlutterPluginRegistrar) {
    registrar.register(SheetGlassFactory(), withId: "dottoday/sheet_glass")
    let channel = FlutterMethodChannel(
      name: "dottoday/sheet_glass", binaryMessenger: registrar.messenger())
    channel.setMethodCallHandler { call, result in
      call.method == "available" ? result(true) : result(FlutterMethodNotImplemented)
    }
    Self.channel = channel
  }

  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
    FlutterStandardMessageCodec.sharedInstance()
  }

  func create(
    withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?
  ) -> FlutterPlatformView {
    SheetGlassView(frame: frame, args: args as? [String: Any] ?? [:])
  }
}

/// One sheet's glass: `radius` for all four corners, `dark` for the app's
/// own theme (chosen in Settings, not the system's).
final class SheetGlassView: NSObject, FlutterPlatformView {
  private let glass: UIVisualEffectView

  init(frame: CGRect, args: [String: Any]) {
    let radius = CGFloat(args["radius"] as? Double ?? 36)
    let dark = args["dark"] as? Bool ?? false
    if #available(iOS 26.0, *) {
      glass = UIVisualEffectView(effect: UIGlassEffect(style: .regular))
      glass.cornerConfiguration = .corners(radius: .fixed(radius))
    } else {
      glass = UIVisualEffectView(effect: UIBlurEffect(style: .systemThickMaterial))
      glass.layer.cornerRadius = radius
      glass.layer.cornerCurve = .continuous
    }
    glass.frame = frame
    glass.clipsToBounds = true
    glass.overrideUserInterfaceStyle = dark ? .dark : .light
    // Flutter's sheet takes every touch: drags, taps on its content.
    glass.isUserInteractionEnabled = false
    super.init()
  }

  func view() -> UIView { glass }
}
