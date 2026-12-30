import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Flutter's binding with a [HapticsGate] in it. Created by `main`, before
/// anything else asks for a binding.
class AppBinding extends WidgetsFlutterBinding {
  @override
  BinaryMessenger createBinaryMessenger() =>
      HapticsGate(super.createBinaryMessenger());
}

/// Holds back every vibration while it is not [isOpen].
///
/// `liquid_glass_widgets` vibrates whenever a drawer is touched or moved and
/// cannot be told not to, and so do Flutter's own wheels. All of them send the
/// same message to the system, so this one place is enough. Everything else
/// passes.
class HapticsGate extends BinaryMessenger {
  /// Stands in front of [_messenger].
  new(this._messenger);

  /// Whether vibrations reach the system, which then has the last word.
  static bool isOpen = false;

  final BinaryMessenger _messenger;

  @override
  Future<ByteData?>? send(String channel, ByteData? message) =>
      !isOpen && _isHaptic(channel, message)
      ? Future.value()
      : _messenger.send(channel, message);

  static bool _isHaptic(String channel, ByteData? message) =>
      channel == SystemChannels.platform.name &&
      SystemChannels.platform.codec.decodeMethodCall(message).method ==
          'HapticFeedback.vibrate';

  @override
  void setMessageHandler(String channel, MessageHandler? handler) =>
      _messenger.setMessageHandler(channel, handler);

  @override
  Future<void> handlePlatformMessage(
    String channel,
    ByteData? data,
    PlatformMessageResponseCallback? callback,
  ) =>
      // Still part of the interface.
      // ignore: deprecated_member_use
      _messenger.handlePlatformMessage(channel, data, callback);
}
