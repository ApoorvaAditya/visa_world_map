import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'friend_name.freezed.dart';

/// What the user calls a friend: trimmed, not empty and not too long.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class FriendName with _$FriendName {
  const new _();

  const factory _internal(String value) = _FriendName;

  /// The most characters a name may have.
  static const int maxLength = 40;

  /// Trims [input] and checks what is left.
  static Either<ValueFailure<String>, FriendName> create(String input) {
    final name = input.trim();
    return name.isEmpty || name.runes.length > maxLength
        ? left(ValueFailure.invalidFormat(failedValue: input))
        : right(FriendName._internal(name));
  }

  /// Whether both name the same friend: the case of letters does not count.
  bool matches(FriendName other) =>
      value.toLowerCase() == other.value.toLowerCase();
}
