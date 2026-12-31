import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:visa_world_map/features/friends/domain/failures/exchange_failure.dart';
import 'package:visa_world_map/features/friends/domain/failures/share_code_failure.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_pasteboard.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_share_codes.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_text_sharer.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';

/// How documents get from one person to another: as a code in a message.
class FriendExchange {
  /// Creates the exchange.
  const new(this._codes, this._sharer, this._pasteboard);

  final IShareCodes _codes;
  final ITextSharer _sharer;
  final IPasteboard _pasteboard;

  /// Shares [message] and, on its own line, the code of [documents].
  @useResult
  Future<Either<ExchangeFailure, Unit>> share(
    NonEmptyList<TravelDocument> documents, {
    required String message,
    required Option<ShareOrigin> from,
  }) => _sharer.share('$message\n${_codes.write(documents)}', from: from);

  /// The documents in [text].
  @useResult
  Either<ShareCodeFailure, NonEmptyList<TravelDocument>> read(String text) =>
      _codes.read(text);

  /// What was copied last.
  @useResult
  Future<Either<ExchangeFailure, Option<String>>> paste() => _pasteboard.read();
}
