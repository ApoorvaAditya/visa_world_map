import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';

part 'validity.freezed.dart';

/// From when until when a document is valid, as far as you have said.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class Validity with _$Validity {
  const new _();

  const factory _internal({
    /// The day it was issued, when known.
    required Option<CalendarDate> issued,

    /// Its last day, when known.
    required Option<CalendarDate> expiry,
  }) = _Validity;

  /// Nothing is known. Such a document always counts.
  static const Validity unknown = Validity._internal(
    issued: None(),
    expiry: None(),
  );

  /// Fails when it would expire before it was issued.
  static Either<ValueFailure<String>, Validity> create({
    Option<CalendarDate> issued = const None(),
    Option<CalendarDate> expiry = const None(),
  }) => switch ((issued, expiry)) {
    (Some(value: final first), Some(value: final last))
        when last.isBefore(first) =>
      left(ValueFailure.invalidFormat(failedValue: '${first.iso}/${last.iso}')),
    _ => right(Validity._internal(issued: issued, expiry: expiry)),
  };

  /// Until [expiry], from an unknown day.
  // ignore: prefer_constructors_over_static_methods (a public constructor would look like it takes any combination)
  static Validity until(CalendarDate expiry) =>
      Validity._internal(issued: const None(), expiry: Some(expiry));

  /// From [issued], without an end.
  // ignore: prefer_constructors_over_static_methods (a public constructor would look like it takes any combination)
  static Validity since(Option<CalendarDate> issued) =>
      Validity._internal(issued: issued, expiry: const None());

  /// Whether it has begun by [date].
  bool hasBegunOn(CalendarDate date) =>
      issued.match(() => true, (first) => !first.isAfter(date));

  /// Whether [date] is in it. Its first and last day are.
  bool includes(CalendarDate date) =>
      hasBegunOn(date) &&
      expiry.match(() => true, (last) => !last.isBefore(date));

  /// How much of it is left on [date], from 1 down to 0. `None` unless both
  /// days are known.
  Option<double> shareLeftOn(CalendarDate date) => Option.Do(($) {
    final first = $(issued);
    final last = $(expiry);
    // The last day still counts.
    final all = first.daysUntil(last) + 1;
    return ((date.daysUntil(last) + 1) / all).clamp(0, 1).toDouble();
  });
}
