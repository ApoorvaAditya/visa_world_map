import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'place_code.freezed.dart';

/// A country or territory: three capital letters.
///
/// ISO 3166-1 alpha-3 where that exists. Kosovo is `UNK`, and places without
/// an ISO code use `XAA` to `XZZ` (see `tool/data/codes.py`).
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class PlaceCode with _$PlaceCode {
  const new _();

  const factory _internal(String value) = _PlaceCode;

  static final RegExp _pattern = RegExp(r'^[A-Z]{3}$');

  /// Validates [input].
  static Either<ValueFailure<String>, PlaceCode> create(String input) =>
      _pattern.hasMatch(input)
      ? right(PlaceCode._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}
