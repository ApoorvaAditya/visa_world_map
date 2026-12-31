import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/services/access_on.dart';
import 'package:visa_world_map/features/visa_map/domain/services/build_timeline.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';

part 'map_view.freezed.dart';

/// A passport of yours that has expired, and its last day.
typedef EndedPassport = ({Passport passport, CalendarDate lastDay});

/// What a loaded map shows: the rules, applied to your documents on a day.
///
/// `copyWith` is disabled: [access] and [timeline] follow from the documents
/// and the day, and it would let callers change one without the other.
@Freezed(copyWith: false)
abstract class MapView with _$MapView {
  const new _();

  const factory _internal({
    required VisaMapData data,
    required IList<TravelDocument> documents,
    required CalendarDate today,

    /// Per place, today.
    required IMap<PlaceCode, PlaceAccess> access,

    /// What has changed until today, and what will.
    required Timeline timeline,

    /// Only show these. Empty shows everything.
    required ISet<AccessStatus> filter,
  }) = _MapView;

  /// The map with [documents] on [today].
  ///
  /// Without a valid passport there are no answers to filter, so [filter] is
  /// dropped.
  // ignore: prefer_constructors_over_static_methods (a public constructor with arguments would look like it takes any combination; this one derives what follows from the rest)
  static MapView of({
    required VisaMapData data,
    required Iterable<TravelDocument> documents,
    required CalendarDate today,
    Iterable<AccessStatus> filter = const {},
  }) => MapView._internal(
    data: data,
    documents: IList(documents),
    today: today,
    access: accessOn(today, documents, data.catalog).lock,
    timeline: buildTimeline(today, documents, data.catalog),
    filter: _passportsOn(today, documents).isEmpty
        ? const ISetConst({})
        : ISet(filter),
  );

  static List<Passport> _passportsOn(
    CalendarDate date,
    Iterable<TravelDocument> documents,
  ) => [
    for (final passport in documents.whereType<Passport>())
      if (passport.isValidOn(date)) passport,
  ];

  /// The same map with other [documents].
  MapView withDocuments(Iterable<TravelDocument> documents) => MapView.of(
    data: data,
    documents: documents,
    today: today,
    filter: filter,
  );

  /// The same map when it is [today].
  MapView onDay(CalendarDate today) => today == this.today
      ? this
      : MapView.of(
          data: data,
          documents: documents,
          today: today,
          filter: filter,
        );

  /// What [access] will be on [date], with the documents of today.
  IMap<PlaceCode, PlaceAccess> accessLater(CalendarDate date) =>
      accessOn(date, documents, data.catalog).lock;

  /// The answer of [accessLater] for one [place].
  PlaceAccess placeLater(PlaceCode place, CalendarDate date) =>
      accessTo(place, date, documents, data.catalog);

  /// What [access] becomes with [changes].
  IMap<PlaceCode, PlaceAccess> accessAfter(Iterable<PlaceChange> changes) =>
      access.addEntries([
        for (final change in changes) MapEntry(change.place, change.after),
      ]);

  /// The same map with [status] added to the filter, or taken out.
  MapView toggling(AccessStatus status) => MapView._internal(
    data: data,
    documents: documents,
    today: today,
    access: access,
    timeline: timeline,
    filter: passports.isEmpty
        ? const ISetConst({})
        : filter.contains(status)
        ? filter.remove(status)
        : filter.add(status),
  );

  /// The same map with nothing filtered out.
  MapView get unfiltered => filter.isEmpty
      ? this
      : MapView._internal(
          data: data,
          documents: documents,
          today: today,
          access: access,
          timeline: timeline,
          filter: const ISetConst({}),
        );

  /// Everything known about places and rules.
  VisaCatalog get catalog => data.catalog;

  /// The passports that count today.
  List<Passport> get passports => _passportsOn(today, documents);

  /// The passport that expired last, when none counts on the day shown.
  /// `None` while one counts, and when you have added none.
  Option<EndedPassport> get endedPassport => passports.isNotEmpty
      ? const None()
      : [
              for (final passport in documents.whereType<Passport>())
                (passport: passport, lastDay: passport.validity.expiry),
            ]
            .sortWith(
              (ended) => ended.lastDay,
              Order.from<CalendarDate>((a, b) => b.compareTo(a)),
            )
            .firstOption;

  /// Whether the filter lets [place] through.
  bool shows(PlaceCode place) =>
      filter.isEmpty || (access[place]?.groups.any(filter.contains) ?? false);

  /// Whether the filter lets [entry] of the timeline through: whether it
  /// changes a place in one of the groups, before or after. The days on which a
  /// passport begins or ends always show: every place depends on one.
  bool showsEntry(TimelineEntry entry) =>
      filter.isEmpty ||
      entry.isAboutPassport ||
      entry.placeChanges.any(
        (change) => {
          ...change.before.groups,
          ...change.after.groups,
        }.any(filter.contains),
      );

  /// How many places have an easiest way in that belongs to the group
  /// [status]. Every place counts once, so the numbers add up. Counts [access]
  /// unless [on] has the answers of another day.
  int countOf(AccessStatus status, {IMap<PlaceCode, PlaceAccess>? on}) =>
      (on ?? access).values
          .where((answer) => answer.status.group == status)
          .length;

  /// How many places the rules have an answer for.
  int get total =>
      AccessStatus.shown.fold(0, (sum, status) => sum + countOf(status));

  /// Places you can enter without an embassy visit.
  int get reachable =>
      access.values.where((answer) => answer.status.isReachable).length;

  /// Which part of [total] is [reachable], from 0 to 1.
  double get reachableShare => total == 0 ? 0 : reachable / total;

  /// Places the filter lets through, of those counted in [total]: what the
  /// globe and the list show. [reachable] while nothing is filtered.
  int get shownCount => filter.isEmpty
      ? reachable
      : access.entries
            .where(
              (entry) =>
                  AccessStatus.shown.contains(entry.value.status.group) &&
                  entry.value.groups.any(filter.contains),
            )
            .length;

  /// Which part of [total] is [shownCount], from 0 to 1.
  double get shownShare => total == 0 ? 0 : shownCount / total;
}
