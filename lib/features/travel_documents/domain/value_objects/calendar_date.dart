import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_period.dart';

part 'calendar_date.freezed.dart';

/// A day on the calendar, without a time or a time zone: what is printed on a
/// passport.
///
/// `copyWith` is disabled: it would let callers add a time.
@Freezed(copyWith: false)
abstract class CalendarDate
    with _$CalendarDate
    implements Comparable<CalendarDate> {
  const new _();

  const factory _internal(DateTime utcMidnight) = _CalendarDate;

  static final RegExp _pattern = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');

  /// Reads `2027-03-14`. Rejects days that do not exist, such as
  /// `2027-02-30`.
  static Either<ValueFailure<String>, CalendarDate> parse(String input) {
    final parts = _pattern.firstMatch(input)?.groups([1, 2, 3]);
    if (parts case [final String y, final String m, final String d]) {
      final date = CalendarDate._internal(
        DateTime.utc(int.parse(y), int.parse(m), int.parse(d)),
      );
      if (date.iso == input) return right(date);
    }
    return left(ValueFailure.invalidFormat(failedValue: input));
  }

  /// The day shown by [moment] on its own clock.
  // ignore: prefer_constructors_over_static_methods (a public constructor with arguments would look like it skips validation; this one cannot produce an invalid date)
  static CalendarDate of(DateTime moment) => CalendarDate._internal(
    DateTime.utc(moment.year, moment.month, moment.day),
  );

  /// `2027-03-14`. Four digits hold every year a document can name.
  String get iso => utcMidnight.toIso8601String().substring(0, 10);

  /// This day as a local [DateTime] at midnight, for formatting and pickers.
  DateTime get local =>
      DateTime(utcMidnight.year, utcMidnight.month, utcMidnight.day);

  /// The day [days] later (earlier when negative).
  CalendarDate addDays(int days) => CalendarDate._internal(
    DateTime.utc(utcMidnight.year, utcMidnight.month, utcMidnight.day + days),
  );

  /// The day one [period] later. A month later than 31 January is the last
  /// day of February.
  CalendarDate add(CalendarPeriod period) => switch (period.unit) {
    PeriodUnit.days => addDays(period.count),
    PeriodUnit.weeks => addDays(period.count * 7),
    PeriodUnit.months => addMonths(period.count),
    PeriodUnit.years => addMonths(period.count * 12),
  };

  /// The day [months] later (earlier when negative), or the last one of that
  /// month when it is shorter.
  CalendarDate addMonths(int months) {
    final month = utcMidnight.month + months;
    final lastDay = DateTime.utc(utcMidnight.year, month + 1, 0).day;
    final day = utcMidnight.day > lastDay ? lastDay : utcMidnight.day;
    return CalendarDate._internal(DateTime.utc(utcMidnight.year, month, day));
  }

  /// How many days from this day to [other]; negative when [other] is
  /// earlier.
  int daysUntil(CalendarDate other) =>
      other.utcMidnight.difference(utcMidnight).inDays;

  /// How long it is from this day to [other], the way people say it. Nothing
  /// is left when [other] is earlier.
  TimeLeft timeUntil(CalendarDate other) {
    if (!other.isAfter(this)) return const TimeLeft._internal(0, 0);
    final months =
        (other.utcMidnight.year - utcMidnight.year) * 12 +
        other.utcMidnight.month -
        utcMidnight.month;
    return TimeLeft._internal(
      daysUntil(other),
      addMonths(months).isAfter(other) ? months - 1 : months,
    );
  }

  /// Whether this day comes before [other].
  bool isBefore(CalendarDate other) => compareTo(other) < 0;

  /// Whether this day comes after [other].
  bool isAfter(CalendarDate other) => compareTo(other) > 0;

  @override
  int compareTo(CalendarDate other) => utcMidnight.compareTo(other.utcMidnight);
}

/// The time from one day to a later one, in the unit that suits its length:
/// days, then months, then years. See [CalendarDate.timeUntil].
///
/// `copyWith` is disabled: the days and the months describe the same time.
@Freezed(copyWith: false)
abstract class TimeLeft with _$TimeLeft {
  const new _();

  const factory _internal(int totalDays, int wholeMonths) = _TimeLeft;

  static const int _daysShown = 60;
  static const int _monthsShown = 12;

  /// Calls the function for the unit to use.
  ///
  /// Under 60 days that is [days], under a year [months], rounded down, and
  /// otherwise [years] with the whole months on top of them (0 to 11).
  T match<T>({
    required T Function(int count) days,
    required T Function(int count) months,
    required T Function(int years, int months) years,
  }) => totalDays < _daysShown
      ? days(totalDays)
      : wholeMonths < _monthsShown
      ? months(wholeMonths)
      : years(wholeMonths ~/ 12, wholeMonths % 12);
}
