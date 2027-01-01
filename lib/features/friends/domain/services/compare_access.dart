import 'package:app_core/app_core.dart';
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

/// The [Standing] of you, then of each of [friends], on the day of [view].
List<Standing> standingsOf(MapView view, NonEmptyList<Friend> friends) => [
  standingOf(view.documents, view.today, view.catalog),
  for (final friend in friends.items)
    standingOf(friend.documents.items, view.today, view.catalog),
];

/// Whether the app knows enough about you and all [friends]. Otherwise numbers
/// and lists would claim that somebody cannot go where nobody knows.
bool isComparable(MapView view, NonEmptyList<Friend> friends) =>
    standingsOf(view, friends).every((standing) => standing == Standing.ready);

/// The ways a group can get in, the easiest first. Nobody needs to get a visa
/// for the first, whatever they hold.
const List<AccessStatus> groupWays = [
  AccessStatus.noVisa,
  AccessStatus.onArrival,
  AccessStatus.online,
  AccessStatus.embassy,
  AccessStatus.restricted,
  AccessStatus.noData,
];

/// What [status] asks of somebody who travels with others: your own country and
/// a visa you hold ask no more than a place without visas.
AccessStatus _asked(AccessStatus status) => switch (status) {
  AccessStatus.home ||
  AccessStatus.covered ||
  AccessStatus.noVisa => AccessStatus.noVisa,
  AccessStatus.onArrival ||
  AccessStatus.online ||
  AccessStatus.embassy ||
  AccessStatus.restricted ||
  AccessStatus.noData ||
  AccessStatus.notSet => status,
};

/// How each of a group gets into one place.
@freezed
abstract class GroupAccess with _$GroupAccess {
  /// The answers of everyone: yours first, then those of your friends.
  const factory(NonEmptyList<PlaceAccess> each) = _GroupAccess;

  const new _();

  /// What it takes to go together: the hardest way in of all. Without data for
  /// one there is none for all.
  AccessStatus get together => _asked(
    each.items
        .map((access) => access.status)
        .reduce((a, b) => a.isEasierThan(b) ? b : a),
  );

  /// Whether one of those who have it the hardest is asked for something the
  /// app cannot check.
  bool get hasCondition {
    final hardest = together;
    return each.items.any(
      (access) => _asked(access.status) == hardest && access.hasCondition,
    );
  }

  /// The positions in [each] of those who have it harder than somebody else.
  /// Empty when it is the same for all.
  List<int> get harderFor {
    final hardest = together;
    final indexes = [
      for (final (index, access) in each.items.indexed)
        if (_asked(access.status) == hardest) index,
    ];
    return indexes.length == each.length ? const [] : indexes;
  }
}

/// Your answers next to those of your friends, for every place.
///
/// `copyWith` is disabled: everything follows from the answers.
@Freezed(copyWith: false)
abstract class AccessComparison with _$AccessComparison {
  const new _();

  const factory _internal({
    required IMap<PlaceCode, GroupAccess> places,

    /// Per place how the group gets in, for the globe.
    required IMap<PlaceCode, AccessStatus> together,

    /// The places of each of the [groupWays].
    required IMap<AccessStatus, IList<PlaceCode>> byWay,

    /// How many places everyone can enter without an embassy visit.
    required int reachableByAll,
  }) = _AccessComparison;

  /// The places the group enters in [way].
  IList<PlaceCode> of(AccessStatus way) => byWay[way] ?? const IListConst([]);

  /// How many places the app has an answer for, for everyone.
  int get total => _countOf(AccessStatus.groups);

  /// How many of [total] a [filter] lets through. Without one, those everyone
  /// can enter without an embassy visit.
  int shownCount(ISet<AccessStatus> filter) =>
      filter.isEmpty ? reachableByAll : _countOf(filter);

  int _countOf(Iterable<AccessStatus> ways) =>
      ways.fold(0, (sum, way) => sum + of(way).length);
}

/// Puts your answers next to those of your [friends]. All come from
/// `accessOn` for the same places and day.
AccessComparison compareAccess(
  IMap<PlaceCode, PlaceAccess> yours,
  NonEmptyList<IMap<PlaceCode, PlaceAccess>> friends,
) {
  final places = {
    for (final MapEntry(key: code, value: access) in yours.entries)
      code: GroupAccess(
        NonEmptyList.of(access, [
          for (final friend in friends.items)
            friend[code] ?? PlaceAccess.noData,
        ]),
      ),
  };
  final together = {
    for (final MapEntry(key: code, value: group) in places.entries)
      code: group.together,
  };
  final byWay = <AccessStatus, List<PlaceCode>>{};
  for (final MapEntry(key: code, value: way) in together.entries) {
    (byWay[way] ??= []).add(code);
  }
  return AccessComparison._internal(
    places: places.lock,
    together: together.lock,
    byWay: {
      for (final MapEntry(key: way, value: codes) in byWay.entries)
        way: codes.lock,
    }.lock,
    reachableByAll: together.values.where((way) => way.isReachable).length,
  );
}

/// Compares you with friends, and remembers what it worked out: the globe and
/// the page ask for the same, and each friend's answers stay the same whoever
/// else is compared.
class AccessComparer {
  ({VisaCatalog catalog, CalendarDate today})? _day;
  final _friends = <Friend, IMap<PlaceCode, PlaceAccess>>{};
  ({
    IList<TravelDocument> yours,
    IList<Friend> friends,
    AccessComparison answer,
  })?
  _last;

  /// [compareAccess] of the documents of [view] and those of [friends], on the
  /// day of [view]. The filter of [view] does not matter.
  AccessComparison compare(MapView view, NonEmptyList<Friend> friends) {
    final day = _day;
    if (day == null ||
        !identical(day.catalog, view.catalog) ||
        day.today != view.today) {
      _day = (catalog: view.catalog, today: view.today);
      _friends.clear();
      _last = null;
    }
    final last = _last;
    if (last != null &&
        last.yours == view.documents &&
        last.friends == friends.items) {
      return last.answer;
    }
    final answer = compareAccess(
      view.access,
      NonEmptyList.of(_accessOf(view, friends.first), [
        for (final friend in friends.items.skip(1)) _accessOf(view, friend),
      ]),
    );
    _last = (yours: view.documents, friends: friends.items, answer: answer);
    return answer;
  }

  IMap<PlaceCode, PlaceAccess> _accessOf(MapView view, Friend friend) =>
      _friends.putIfAbsent(
        friend,
        () => accessOn(view.today, friend.documents.items, view.catalog).lock,
      );
}
