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
    required List<TravelDocument> documents,
    required CalendarDate today,

    /// A later day to show instead of today.
    required Option<CalendarDate> preview,

    /// Per place, on the day shown.
    required Map<PlaceCode, PlaceAccess> access,

    /// What will change after today.
    required List<TimelineEntry> timeline,

    /// Only show these. Empty shows everything.
    required Set<AccessStatus> filter,
  }) = _MapView;

  /// The map with [documents] on [today], or on [preview] when that is later.
  ///
  /// Without a valid passport on the day shown there are no answers to filter,
  /// so [filter] is dropped.
  // ignore: prefer_constructors_over_static_methods (a public constructor with arguments would look like it takes any combination; this one derives what follows from the rest)
  static MapView of({
    required VisaMapData data,
    required List<TravelDocument> documents,
    required CalendarDate today,
    Option<CalendarDate> preview = const None(),
    Set<AccessStatus> filter = const {},
  }) {
    final later = preview.filter((day) => day.isAfter(today));
    final date = later.getOrElse(() => today);
    return MapView._internal(
      data: data,
      documents: documents,
      today: today,
      preview: later,
      access: accessOn(date, documents, data.catalog),
      timeline: buildTimeline(today, documents, data.catalog),
      filter: _passportsOn(date, documents).isEmpty ? const {} : filter,
    );
  }

  static List<Passport> _passportsOn(
    CalendarDate date,
    List<TravelDocument> documents,
  ) => [
    for (final passport in documents.whereType<Passport>())
      if (passport.isValidOn(date)) passport,
  ];

  /// The same map with other [documents].
  MapView withDocuments(List<TravelDocument> documents) => MapView.of(
    data: data,
    documents: documents,
    today: today,
    preview: preview,
    filter: filter,
  );

  /// The same map when it is [today].
  MapView onDay(CalendarDate today) => today == this.today
      ? this
      : MapView.of(
          data: data,
          documents: documents,
          today: today,
          preview: preview,
          filter: filter,
        );

  /// The same map as of [date]; `None` goes back to today.
  MapView previewing(Option<CalendarDate> date) => MapView.of(
    data: data,
    documents: documents,
    today: today,
    preview: date,
    filter: filter,
  );

  /// The same map with [status] added to the filter, or taken out.
  MapView toggling(AccessStatus status) => MapView.of(
    data: data,
    documents: documents,
    today: today,
    preview: preview,
    filter: filter.contains(status)
        ? filter.difference({status})
        : {...filter, status},
  );

  /// The day shown.
  CalendarDate get date => preview.getOrElse(() => today);

  /// Everything known about places and rules.
  VisaCatalog get catalog => data.catalog;

  /// The passports that count on the day shown.
  List<Passport> get passports => _passportsOn(date, documents);

  /// The passport that expired last, when none counts on the day shown.
  /// `None` while one counts, and when you have added none.
  Option<EndedPassport> get endedPassport => passports.isNotEmpty
      ? const None()
      : [
              for (final passport in documents.whereType<Passport>())
                if (passport.expiry case Some(value: final lastDay))
                  (passport: passport, lastDay: lastDay),
            ]
            .sortWith(
              (ended) => ended.lastDay,
              Order.from<CalendarDate>((a, b) => b.compareTo(a)),
            )
            .firstOption;

  /// Whether the filter lets [place] through.
  bool shows(PlaceCode place) =>
      filter.isEmpty || (access[place]?.groups.any(filter.contains) ?? false);

  /// How many places have [status] as their easiest way in. Every place counts
  /// once, so the numbers add up.
  int countOf(AccessStatus status) =>
      access.values.where((answer) => answer.status == status).length;

  /// Places you can enter without an embassy visit, home not counted.
  int get reachable =>
      access.values.where((answer) => answer.status.isReachable).length;
}
