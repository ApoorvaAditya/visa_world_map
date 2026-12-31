import AudioToolbox
import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Reminders also show while the app is open.
    UNUserNotificationCenter.current().delegate = self
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    let channel = FlutterMethodChannel(
      name: "visado/sound", binaryMessenger: engineBridge.applicationRegistrar.messenger())
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "wake": TickSound.wake()
      case "tick": TickSound.play()
      default: return result(FlutterMethodNotImplemented)
      }
      result(nil)
    }
  }
}

/// The tick of a wheel, played by the system, so that it follows the silent
/// switch, needs no audio session and leaves music alone.
private enum TickSound {
  /// More than this would pile up, and still be heard after the number has
  /// landed or its page is gone. The system cannot be told to stop them.
  private static let mostWaiting = 2

  private static let tick: SystemSoundID = 1157
  private static let silence: SystemSoundID = {
    var sound: SystemSoundID = 0
    let asset = FlutterDartProject.lookupKey(forAsset: "assets/sounds/silence.wav")
    if let file = Bundle.main.url(forResource: asset, withExtension: nil) {
      AudioServicesCreateSystemSoundID(file as CFURL, &sound)
    }
    return sound
  }()

  // Only used on the main thread.
  private static var waiting = 0
  private static var lastTick = Date.distantPast
  private static var awakeUntil = Date.distantPast

  /// Plays a second without sound. iOS puts the speaker to sleep half a second
  /// after the last sound, and the next one then comes 0.2 seconds late
  /// (measured on an iPhone 15 Pro Max).
  static func wake() {
    guard Date() > awakeUntil else { return }
    awakeUntil = Date(timeIntervalSinceNow: 1)
    AudioServicesPlaySystemSound(silence)
  }

  static func play() {
    // One that never ended, because of a call for example, does not count.
    if lastTick.timeIntervalSinceNow < -1 { waiting = 0 }
    guard waiting < mostWaiting else { return }
    waiting += 1
    lastTick = Date()
    AudioServicesPlaySystemSoundWithCompletion(tick) {
      DispatchQueue.main.async { waiting = max(0, waiting - 1) }
    }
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
