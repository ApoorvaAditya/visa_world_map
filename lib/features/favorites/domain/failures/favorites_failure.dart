import 'package:freezed_annotation/freezed_annotation.dart';

part 'favorites_failure.freezed.dart';

/// Every way a favorites operation can fail.
@freezed
sealed class FavoritesFailure with _$FavoritesFailure {
  /// Local storage could not be read or written.
  const factory storage() = FavoritesStorageFailure;

  /// Stored favorites exist but are not valid.
  const factory corruptedData() = FavoritesCorruptedDataFailure;
}
