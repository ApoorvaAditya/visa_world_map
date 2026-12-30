import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';

part 'validity.freezed.dart';

/// From when until when a document is valid.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class Validity with _$Validity {
  const new _();

  const factory _internal({
    /// The day it was issued.
    required CalendarDate issued,

    /// Its last day.
    required CalendarDate expiry,
  }) = _Validity;

  /// Fails when it would expire before it was issued.
  static Either<ValueFailure<String>, Validity> create({
    required CalendarDate issued,
    required CalendarDate expiry,
  }) => expiry.isBefore(issued)
      ? left(
          ValueFailure.invalidFormat(
            failedValue: '${issued.iso}/${expiry.iso}',
          ),
        )
      : right(Validity._internal(issued: issued, expiry: expiry));

  /// Whether [date] is in it. Its first and last day are.
  bool includes(CalendarDate date) =>
      !issued.isAfter(date) && !expiry.isBefore(date);

  /// How much of it is left on [date], from 1 down to 0.
  double shareLeftOn(CalendarDate date) {
    // The last day still counts.
    final all = issued.daysUntil(expiry) + 1;
    return ((date.daysUntil(expiry) + 1) / all).clamp(0, 1).toDouble();
  }
}
