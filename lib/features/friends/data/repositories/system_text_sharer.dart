import 'dart:ui' show Rect;

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:share_plus/share_plus.dart';
import 'package:visa_world_map/features/friends/domain/failures/exchange_failure.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_text_sharer.dart';

/// [ITextSharer] with the system's share sheet.
@LazySingleton(as: ITextSharer)
final class SystemTextSharer implements ITextSharer {
  /// Creates the sharer on top of [_share].
  const new(this._share, this._logger);

  final SharePlus _share;
  final AppLogger _logger;

  @override
  Future<Either<ExchangeFailure, Unit>> share(
    String text, {
    required Option<ShareOrigin> from,
  }) => TaskEither.tryCatch(
    () async {
      await _share.share(
        ShareParams(
          text: text,
          sharePositionOrigin: from
              .map(
                (origin) => Rect.fromLTWH(
                  origin.left,
                  origin.top,
                  origin.width,
                  origin.height,
                ),
              )
              .toNullable(),
        ),
      );
      return unit;
    },
    (error, _) {
      // Not the text: what somebody holds is theirs.
      _logger.warning('Could not share: ${error.runtimeType}');
      return const ExchangeFailure.sharing();
    },
  ).run();
}
