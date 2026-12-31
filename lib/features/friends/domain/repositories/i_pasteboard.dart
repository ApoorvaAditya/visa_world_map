import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:visa_world_map/features/friends/domain/failures/exchange_failure.dart';

/// The text that was copied last. Never throws.
abstract interface class IPasteboard {
  /// The copied text; `None` when there is none.
  @useResult
  Future<Either<ExchangeFailure, Option<String>>> read();
}
