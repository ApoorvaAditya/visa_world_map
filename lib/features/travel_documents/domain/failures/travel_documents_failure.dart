import 'package:freezed_annotation/freezed_annotation.dart';

part 'travel_documents_failure.freezed.dart';

/// Every way loading or saving travel documents can fail.
@freezed
sealed class TravelDocumentsFailure with _$TravelDocumentsFailure {
  /// Local storage could not be read or written.
  const factory storage() = TravelDocumentsStorageFailure;

  /// Stored documents exist but cannot be understood.
  const factory corruptedData() = TravelDocumentsCorruptedDataFailure;
}
