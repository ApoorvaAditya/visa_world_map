import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'flag_code.freezed.dart';

/// The two capitals that make a flag, such as `IN`.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class FlagCode with _$FlagCode {
  const new _();

  const factory _internal(String value) = _FlagCode;

  static final RegExp _pattern = RegExp(r'^[A-Z]{2}$');

  /// `None` when [input] is not two capitals.
  static Option<FlagCode> create(String input) =>
      _pattern.hasMatch(input) ? Some(FlagCode._internal(input)) : const None();

  /// The flag as text.
  String get emoji => String.fromCharCodes([
    for (final letter in value.codeUnits) 0x1F1E6 + letter - 0x41,
  ]);
}
