import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:visa_world_map/features/friends/domain/failures/exchange_failure.dart';

/// Where on the screen a share sheet comes from, in logical pixels. iPad and
/// Mac show it next to what was tapped.
typedef ShareOrigin = ({double left, double top, double width, double height});

/// Hands text to the system to be sent elsewhere. Never throws.
abstract interface class ITextSharer {
  /// Offers [text] in the system's share sheet. Closing the sheet without
  /// sending is no failure.
  @useResult
  Future<Either<ExchangeFailure, Unit>> share(
    String text, {
    required Option<ShareOrigin> from,
  });
}
