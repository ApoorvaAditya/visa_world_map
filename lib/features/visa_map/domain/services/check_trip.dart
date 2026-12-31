import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/access_on.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/stay.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/trip.dart';

part 'check_trip.freezed.dart';

/// Why a way in does not do for a whole trip.
@freezed
sealed class TripProblem with _$TripProblem {
  /// It lets you stay until [lastDay] at most, and the trip goes on.
  const factory tooLong(CalendarDate lastDay) = TripTooLong;

  /// [document] ends on [lastDay], before the trip does.
  const factory documentEnds(TravelDocument document, CalendarDate lastDay) =
      TripDocumentEnds;
}

/// A way in on the day of arrival, and whether it does for the whole trip.
@freezed
abstract class TripWay with _$TripWay {
  /// Creates the answer for [way].
  const factory({
    required AccessWay way,

    /// Why it does not do. Empty when it does.
    required IList<TripProblem> problems,
  }) = _TripWay;

  const new _();

  /// Whether it does for the whole trip without a visit to an embassy.
  bool get works => problems.isEmpty && way.status.isReachable;
}

/// Whether your documents are good for a trip.
@freezed
sealed class TripCheck with _$TripCheck {
  /// You have no passport that is valid on the day of arrival.
  const factory noPassport() = TripWithoutPassport;

  /// None of your passports has rules for the place.
  const factory unknown() = TripUnknown;

  /// The [ways] in, the best one first.
  const factory answered(
    NonEmptyList<TripWay> ways, {

    /// Your passport, when it ends less than [passportMargin] months after the
    /// trip. Many countries ask for that much, and the rules do not say which.
    required Option<({Passport passport, CalendarDate lastDay})> endsSoon,
  }) = TripAnswered;
}

/// How many months many countries want a passport to be valid for.
const int passportMargin = 6;

/// Whether the documents of [view] are good for [trip] to [place].
///
/// What counts is the day of arrival: a rule that changes during a visit is
/// for those who come later. Earlier visits, which use up some of a stay, are
/// not known.
TripCheck checkTrip(MapView view, PlaceCode place, Trip trip) {
  final access =
      accessOn(trip.arrival, view.documents, view.catalog)[place] ??
      PlaceAccess.noData;
  if (access == PlaceAccess.notSet) return const TripCheck.noPassport();
  // They come easiest first. What does for the whole trip goes before it.
  final (others, works) = [
    for (final way in access.ways)
      TripWay(way: way, problems: _problemsOf(way, trip).toIList()),
  ].partition((way) => way.works);
  return NonEmptyList.fromList([...works, ...others]).match(
    () => const TripCheck.unknown(),
    (ways) =>
        TripCheck.answered(ways, endsSoon: _endsSoon(ways.first.way, trip)),
  );
}

Iterable<TripProblem> _problemsOf(AccessWay way, Trip trip) sync* {
  if (way.stay case Some(value: StayUpTo(:final period))) {
    // The day of arrival is the first one.
    final lastDay = trip.arrival.add(period).addDays(-1);
    if (lastDay.isBefore(trip.departure)) yield TripProblem.tooLong(lastDay);
  }
  for (final document in _neededFor(way)) {
    if (document.expiry case Some(value: final lastDay)
        when lastDay.isBefore(trip.departure)) {
      yield TripProblem.documentEnds(document, lastDay);
    }
  }
}

/// What has to be valid until the end. You may always stay in your own
/// country.
List<TravelDocument> _neededFor(AccessWay way) => switch (way) {
  HomeWay() => const [],
  CoveredWay(:final document) => [document],
  RuleWay(:final passport) => [passport],
  PerkWay(:final passport, :final document) => [
    passport,
    // Some count for a while after they have ended.
    if (way.perk.validity is! ExpiredWithin) document,
  ],
};

Option<({Passport passport, CalendarDate lastDay})> _endsSoon(
  AccessWay way,
  Trip trip,
) => switch (way) {
  RuleWay(:final passport) || PerkWay(:final passport)
      when !passport.validity.expiry.isBefore(trip.departure) &&
          passport.validity.expiry.isBefore(
            trip.departure.addMonths(passportMargin),
          ) =>
    Some((passport: passport, lastDay: passport.validity.expiry)),
  _ => const None(),
};
