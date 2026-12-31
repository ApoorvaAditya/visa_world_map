import 'package:freezed_annotation/freezed_annotation.dart';

part 'friends_failure.freezed.dart';

/// Every way reading or saving friends can fail.
@freezed
sealed class FriendsFailure with _$FriendsFailure {
  /// Local storage could not be read or written.
  const factory storage() = FriendsStorageFailure;

  /// Stored friends exist but are not valid.
  const factory corruptedData() = FriendsCorruptedDataFailure;
}
