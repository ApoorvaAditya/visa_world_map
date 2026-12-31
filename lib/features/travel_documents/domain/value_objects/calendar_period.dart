import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'calendar_period.freezed.dart';

/// What a [CalendarPeriod] counts.
enum PeriodUnit {
  /// Days.
  days,

  /// Weeks.
  weeks,

  /// Calendar months.
  months,

  /// Calendar years.
  years;

  /// About how many days one of this unit lasts. Each unit is longer than
  /// the one before it, so comparing stays by days keeps their order.
  ///
  /// @increasing
  /// @ensures result >= 1
  int get approximateDays => switch (this) {
    .days => 1,
    .weeks => 7,
    .months => 30,
    .years => 365,
  };
}

/// A length of time on the calendar, such as 30 days or 6 months.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class CalendarPeriod with _$CalendarPeriod {
  const new _();

  const factory _internal(int count, PeriodUnit unit) = _CalendarPeriod;

  static final RegExp _pattern = RegExp(r'^P([1-9]\d{0,3})([A-Z])$');

  /// Reads an ISO 8601 duration with a single unit: `P30D`, `P6W`, `P3M`,
  /// `P1Y`.
  static Either<ValueFailure<String>, CalendarPeriod> parse(String input) =>
      switch (_pattern.firstMatch(input)?.groups([1, 2])) {
        [final String count, final String letter] => Either.fromOption(
          Option.fromNullable(_units[letter])
              .map((unit) => CalendarPeriod._internal(int.parse(count), unit)),
          () => ValueFailure.invalidFormat(failedValue: input),
        ),
        _ => left(ValueFailure.invalidFormat(failedValue: input)),
      };

  static const Map<String, PeriodUnit> _units = {
    'D': PeriodUnit.days,
    'W': PeriodUnit.weeks,
    'M': PeriodUnit.months,
    'Y': PeriodUnit.years,
  };

  /// Rough length, to compare two periods.
  // `this.`: a bare `unit` is fpdart's.
  int get approximateDays => count * this.unit.approximateDays;
}
