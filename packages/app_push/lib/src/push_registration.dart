import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:app_push/src/push_service.dart';
import 'package:app_push/src/push_types.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

/// Keeps the backend's list of device tokens right: a token is registered
/// while a user is signed in and notifications are allowed, re-registered
/// when the transport rotates it, and removed on sign-out.
///
/// It does not know about authentication: the app calls [signedIn] and
/// [signedOut] from its auth-state listener, and [enable] from its
/// "turn on notifications" action. Never throws; failures are logged and the
/// next token change or sign-in tries again.
abstract interface class PushRegistration {
  /// A user signed in: register this device if notifications are allowed, and
  /// keep it registered while the user stays signed in.
  Future<void> signedIn();

  /// The user signed out: stop registering, remove this device's token from
  /// the backend and from the push service.
  Future<void> signedOut();

  /// Asks for notification permission and, if the user allows it and is
  /// signed in, registers this device.
  @useResult
  Future<Either<PushFailure, PushPermission>> enable();
}

/// [PushRegistration] over a [PushService] and a [PushTokenRegistrar].
@LazySingleton(as: PushRegistration)
final class DefaultPushRegistration implements PushRegistration {
  /// Creates the flow for this device.
  new(this._service, this._registrar, this._device, this._logger);

  final PushService _service;
  final PushTokenRegistrar _registrar;
  final PushDevice _device;
  final AppLogger _logger;

  StreamSubscription<PushToken>? _subscription;
  Option<PushToken> _registered = const None();
  bool _signedIn = false;

  @override
  Future<void> signedIn() async {
    _signedIn = true;
    await _subscription?.cancel();
    _subscription = _service.tokenChanges.listen(
      (token) => unawaited(_register(token)),
      onError: (Object error, StackTrace stackTrace) => _logger.error(
        'Push token stream error',
        error: error,
        stackTrace: stackTrace,
      ),
    );
    await _registerCurrent();
  }

  @override
  Future<void> signedOut() async {
    _signedIn = false;
    await _subscription?.cancel();
    _subscription = null;
    final token = _registered.match(_service.token, (t) async => Some(t));
    await (await token).match(() async {}, (t) async {
      final removed = await _registrar.unregister(t);
      if (removed.isLeft()) {
        _logger.warning('Could not unregister the push token');
      }
    });
    _registered = const None();
    final deleted = await _service.deleteToken();
    if (deleted.isLeft()) _logger.warning('Could not delete the push token');
  }

  @override
  Future<Either<PushFailure, PushPermission>> enable() async {
    final result = await _service.requestPermission();
    if (result.isRight() && _signedIn) await _registerCurrent();
    return result;
  }

  Future<void> _registerCurrent() async {
    final permission = await _service.permission();
    if (permission == PushPermission.denied ||
        permission == PushPermission.notDetermined) {
      return;
    }
    await (await _service.token()).match(() async {}, _register);
  }

  Future<void> _register(PushToken token) async {
    if (!_signedIn || _registered == Some(token)) return;
    final previous = _registered;
    final result = await _registrar.register(token, _device.platform);
    if (result.isLeft()) {
      _logger.warning('Could not register the push token');
      return;
    }
    _registered = Some(token);
    // A rotated token replaces the old one.
    await previous.match(() async {}, (old) async {
      if ((await _registrar.unregister(old)).isLeft()) {
        _logger.warning('Could not unregister the rotated push token');
      }
    });
  }

  /// Stops listening for token changes.
  Future<void> dispose() async {
    await _subscription?.cancel();
    _subscription = null;
  }
}
