import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/access_on.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';

part 'compare_access.freezed.dart';

/// Whether somebody's documents say enough to compare.
enum Standing {
  /// A valid passport that the app has rules for.
  ready,

  /// No passport at all.
  noPassport,

  /// No passport that is valid on the day.
  passportNotValid,

  /// No valid passport that the app has rules for.
  noRules,
}

/// The [Standing] of the holder of [documents] on [today].
Standing standingOf(
  Iterable<TravelDocument> documents,
  CalendarDate today,
  VisaCatalog catalog,
) {
  final passports = documents.whereType<Passport>();
  final valid = passports.where((passport) => passport.isValidOn(today));
  return passports.isEmpty
      ? Standing.noPassport
      : valid.isEmpty
      ? Standing.passportNotValid
      : valid.any((passport) => catalog.passports.containsKey(passport.issuer))
      ? Standing.ready
      : Standing.noRules;
}

/// Who of two can enter a place without going to an embassy.
enum Reach {
  /// Only you.
  onlyYou,

  /// Only your friend.
  onlyFriend,

  /// Both of you.
  both,

  /// Neither of you.
  neither,
}

/// How each of two gets into one place.
@freezed
abstract class PairedAccess with _$PairedAccess {
  /// Creates the pair.
  const factory({required PlaceAccess yours, required PlaceAccess theirs}) =
      _PairedAccess;
  const new _();

  /// The harder of the two ways in: what it takes to go together. Without
  /// data for one of you there is none for both.
  AccessStatus get harder =>
      yours.status.isEasierThan(theirs.status) ? theirs.status : yours.status;

  /// Who can go. `null` when that is not known for one of you, which is not
  /// the same as not being able to.
  Reach? get reach => switch (harder) {
    AccessStatus.noData || AccessStatus.notSet => null,
    AccessStatus.home ||
    AccessStatus.noVisa ||
    AccessStatus.covered ||
    AccessStatus.onArrival ||
    AccessStatus.online ||
    AccessStatus.embassy ||
    AccessStatus.restricted => switch ((
      yours.status.isReachable,
      theirs.status.isReachable,
    )) {
      (true, true) => Reach.both,
      (true, false) => Reach.onlyYou,
      (false, true) => Reach.onlyFriend,
      (false, false) => Reach.neither,
    },
  };
}

/// Your answers next to your friend's, for every place.
///
/// `copyWith` is disabled: everything follows from the answers.
@Freezed(copyWith: false)
abstract class AccessComparison with _$AccessComparison {
  const new _();

  const factory _internal({
    required IMap<PlaceCode, PairedAccess> places,

    /// Per place the harder way in, for the globe.
    required IMap<PlaceCode, AccessStatus> harder,

    /// The places of each [Reach], those without an answer left out.
    required IMap<Reach, IList<PlaceCode>> byReach,

    /// How many places you can reach.
    required int yours,

    /// How many places your friend can reach.
    required int theirs,
  }) = _AccessComparison;

  /// How many places you can both reach.
  int get together => of(Reach.both).length;

  /// The places of [reach].
  IList<PlaceCode> of(Reach reach) => byReach[reach] ?? const IListConst([]);
}

/// Puts your answers next to your friend's. Both come from `accessOn` for the
/// same places and day.
AccessComparison compareAccess(
  IMap<PlaceCode, PlaceAccess> yours,
  IMap<PlaceCode, PlaceAccess> theirs,
) {
  final places = {
    for (final MapEntry(key: code, value: access) in yours.entries)
      code: PairedAccess(
        yours: access,
        theirs: theirs[code] ?? PlaceAccess.noData,
      ),
  };
  final byReach = <Reach, List<PlaceCode>>{};
  for (final MapEntry(key: code, value: pair) in places.entries) {
    if (pair.reach case final reach?) (byReach[reach] ??= []).add(code);
  }
  return AccessComparison._internal(
    places: places.lock,
    harder: {
      for (final MapEntry(key: code, value: pair) in places.entries)
        code: pair.harder,
    }.lock,
    byReach: {
      for (final MapEntry(key: reach, value: codes) in byReach.entries)
        reach: codes.lock,
    }.lock,
    yours: places.values.where((pair) => pair.yours.status.isReachable).length,
    theirs: places.values
        .where((pair) => pair.theirs.status.isReachable)
        .length,
  );
}

/// Compares you with a friend, and remembers the last answer: the globe and
/// the page ask for the same one.
class AccessComparer {
  ({
    VisaCatalog catalog,
    IList<TravelDocument> yours,
    CalendarDate today,
    Friend friend,
    AccessComparison answer,
  })?
  _last;

  /// [compareAccess] of the documents of [view] and those of [friend], on the
  /// day of [view]. The filter of [view] does not matter.
  AccessComparison compare(MapView view, Friend friend) {
    final last = _last;
    if (last != null &&
        identical(last.catalog, view.catalog) &&
        last.yours == view.documents &&
        last.today == view.today &&
        last.friend == friend) {
      return last.answer;
    }
    final answer = compareAccess(
      view.access,
      accessOn(view.today, friend.documents.items, view.catalog).lock,
    );
    _last = (
      catalog: view.catalog,
      yours: view.documents,
      today: view.today,
      friend: friend,
      answer: answer,
    );
    return answer;
  }
}
