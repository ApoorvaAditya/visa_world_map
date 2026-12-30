import 'package:flutter/services.dart';

/// The language in which Apple's map names places.
///
/// MapKit names them in the app's languages, which iOS and macOS read when
/// the app starts. So a new language shows from the next start.
abstract final class GlobeLabels {
  static const MethodChannel _channel = MethodChannel('world_globe/labels');

  /// Asks for names in [language] (such as `es`), or, when it is `null`, in
  /// the system's languages again. Only a language that this asked for is
  /// taken back: one chosen in the system's settings for the app stays.
  /// Whether the platform took it: elsewhere than on iOS and macOS, it does
  /// not.
  static Future<bool> follow(String? language) async {
    try {
      await _channel.invokeMethod<void>('language', language);
      return true;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }
}
