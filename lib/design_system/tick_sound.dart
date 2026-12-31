import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// A short tick that the system plays, so it is silent when the phone is.
abstract final class TickSound {
  // Only iOS answers it (`AppDelegate.swift`).
  static const _channel = OptionalMethodChannel('visado/sound');

  static bool get _isIos => defaultTargetPlatform == TargetPlatform.iOS;

  /// Makes the ticks of the next second come on time. Call it a tenth of a
  /// second before the first one: an iPhone's speaker sleeps when it has
  /// nothing to play, and would be late.
  static void wake() {
    if (_isIos) _channel.invokeMethod<void>('wake').ignore();
  }

  /// Plays it: the tick of a wheel on an iPhone, which leaves out those that
  /// come faster than it can play them. Elsewhere the click of a button.
  static void play() =>
      (_isIos
              ? _channel.invokeMethod<void>('tick')
              : SystemSound.play(SystemSoundType.click))
          .ignore();
}
