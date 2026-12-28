import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'flag_code.freezed.dart';

/// Which flag a place has: two capitals for one that every device can show as
/// an emoji, such as `IN`, or the place's own code, such as `XSL`, for one
/// that comes with the app as a picture.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class FlagCode with _$FlagCode {
  const new _();

  const factory _internal(String value) = _FlagCode;

  static final RegExp _pattern = RegExp(r'^([A-Z]{2}|X[A-Z]{2})$');

  /// `None` when [input] is neither of the two.
  static Option<FlagCode> create(String input) =>
      _pattern.hasMatch(input) ? Some(FlagCode._internal(input)) : const None();

  /// What to show: the [emoji], or the [picture] with this code.
  T show<T>({
    required T Function(String text) emoji,
    required T Function(String code) picture,
  }) => value.length == 2
      ? emoji(
          String.fromCharCodes([
            for (final letter in value.codeUnits) 0x1F1E6 + letter - 0x41,
          ]),
        )
      : picture(value);
}
