import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_period.dart';

part 'stay.freezed.dart';

/// How long you may stay.
@freezed
sealed class Stay with _$Stay {
  const new _();

  /// At most [period].
  const factory upTo(CalendarPeriod period) = StayUpTo;

  /// As long as you like.
  const factory unlimited() = StayUnlimited;

  /// Whether this allows more time than [other].
  bool isLongerThan(Stay other) => switch ((this, other)) {
    (StayUpTo(period: final a), StayUpTo(period: final b)) =>
      a.approximateDays > b.approximateDays,
    (StayUnlimited(), StayUpTo()) => true,
    (_, StayUnlimited()) => false,
  };
}
