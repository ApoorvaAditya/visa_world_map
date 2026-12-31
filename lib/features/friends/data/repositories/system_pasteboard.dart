import 'package:app_core/app_core.dart';
import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/friends/domain/failures/exchange_failure.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_pasteboard.dart';

/// [IPasteboard] on the system's clipboard.
@LazySingleton(as: IPasteboard)
final class SystemPasteboard implements IPasteboard {
  /// Creates the pasteboard.
  const new(this._logger);

  final AppLogger _logger;

  @override
  Future<Either<ExchangeFailure, Option<String>>> read() => TaskEither.tryCatch(
    () async => Option.fromNullable(
      (await Clipboard.getData(Clipboard.kTextPlain))?.text,
    ),
    (error, _) {
      _logger.warning('Could not paste: ${error.runtimeType}');
      return const ExchangeFailure.clipboard();
    },
  ).run();
}
