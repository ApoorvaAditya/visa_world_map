import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }
}

/// Shows the app, with its tab bar as on iPhone.
///
/// On iPad the bar would put each label next to its icon. In the side panel
/// there is no room for that, and the labels are cut off.
class MainViewController: FlutterViewController {
  override func viewDidLoad() {
    super.viewDidLoad()
    traitOverrides.horizontalSizeClass = .compact
  }
}
