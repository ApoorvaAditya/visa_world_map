import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';

part 'trip.freezed.dart';

/// The days of a visit.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class Trip with _$Trip {
  const new _();

  const factory _internal({
    /// The day you enter.
    required CalendarDate arrival,

    /// The day you leave.
    required CalendarDate departure,
  }) = _Trip;

  /// Fails when you would leave before you arrive.
  static Either<ValueFailure<String>, Trip> create({
    required CalendarDate arrival,
    required CalendarDate departure,
  }) => departure.isBefore(arrival)
      ? left(
          ValueFailure.invalidFormat(
            failedValue: '${arrival.iso}/${departure.iso}',
          ),
        )
      : right(Trip._internal(arrival: arrival, departure: departure));

  /// How many days it takes. Both the first and the last count, as they do at
  /// a border.
  int get days => arrival.daysUntil(departure) + 1;
}
