import Foundation

#if os(iOS)
  import Flutter
  import UIKit
#else
  import AppKit
  import FlutterMacOS
#endif

/// Offers `GlobeView` to Flutter.
public final class WorldGlobePlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    #if os(iOS)
      let messenger = registrar.messenger()
    #else
      let messenger = registrar.messenger
    #endif
    registrar.addMethodCallDelegate(
      WorldGlobePlugin(),
      channel: FlutterMethodChannel(name: "world_globe/labels", binaryMessenger: messenger)
    )
    #if os(iOS)
      registrar.register(
        GlobeFactory(registrar.messenger()),
        withId: GlobeView.type,
        gestureRecognizersBlockingPolicy:
          FlutterPlatformViewGestureRecognizersBlockingPolicyWaitUntilTouchesEnded
      )
    #else
      registrar.register(GlobeFactory(registrar.messenger), withId: GlobeView.type)
    #endif
  }

  /// `language`: the language in which MapKit names places, from the next
  /// start of the app (`GlobeLabels` in Dart).
  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard call.method == "language" else {
      result(FlutterMethodNotImplemented)
      return
    }
    Labels.follow(call.arguments as? String)
    result(nil)
  }
}

/// MapKit names places in the app's preferred languages, which the system
/// reads from `AppleLanguages` when the app starts. The system's settings for
/// the app write the same key, so only a language set here is taken back.
private enum Labels {
  static let key = "AppleLanguages"
  static let setHere = "world_globe.labels.setHere"

  static func follow(_ language: String?) {
    let defaults = UserDefaults.standard
    if let language {
      defaults.set([language], forKey: key)
      defaults.set(true, forKey: setHere)
    } else if defaults.bool(forKey: setHere) {
      defaults.removeObject(forKey: key)
      defaults.removeObject(forKey: setHere)
    }
  }
}

/// Makes a globe when Flutter shows the widget.
private final class GlobeFactory: NSObject, FlutterPlatformViewFactory {
  private let messenger: FlutterBinaryMessenger

  init(_ messenger: FlutterBinaryMessenger) {
    self.messenger = messenger
  }

  #if os(iOS)
    func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
      FlutterStandardMessageCodec.sharedInstance()
    }

    func create(
      withFrame frame: CGRect, viewIdentifier id: Int64, arguments: Any?
    ) -> FlutterPlatformView {
      GlobeView(id: id, arguments: arguments, messenger: messenger)
    }
  #else
    func createArgsCodec() -> (FlutterMessageCodec & NSObjectProtocol)? {
      FlutterStandardMessageCodec.sharedInstance()
    }

    func create(withViewIdentifier id: Int64, arguments: Any?) -> NSView {
      GlobeView(id: id, arguments: arguments, messenger: messenger)
    }
  #endif
}
