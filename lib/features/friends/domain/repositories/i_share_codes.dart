import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:visa_world_map/features/friends/domain/failures/share_code_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';

/// Turns documents into a text code and back. Never throws.
abstract interface class IShareCodes {
  /// The most characters a text with a code may have.
  static const int maxTextLength = 20000;

  /// The most documents a code holds.
  static const int maxDocuments = 100;

  /// The code of [documents]: of the first [maxDocuments]. Says what they are,
  /// for which country and when, and nothing else.
  String write(NonEmptyList<TravelDocument> documents);

  /// The documents of the first code in [text], with new ids. [text] may be
  /// anything, such as a whole chat message.
  @useResult
  Either<ShareCodeFailure, NonEmptyList<TravelDocument>> read(String text);
}
