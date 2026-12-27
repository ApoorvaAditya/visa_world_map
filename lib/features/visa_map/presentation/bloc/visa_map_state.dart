part of 'visa_map_bloc.dart';

/// State of the map.
@freezed
sealed class VisaMapState with _$VisaMapState {
  /// The bundled data is being read.
  const factory loading({
    @Default(<TravelDocument>[]) List<TravelDocument> documents,
  }) = VisaMapLoading;

  /// The bundled data could not be read.
  const factory failed(
    VisaMapFailure failure, {
    required List<TravelDocument> documents,
  }) = VisaMapFailed;

  /// Everything is known.
  const factory ready({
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
  }) = VisaMapReady;
}

/// What screens ask of a loaded map.
extension VisaMapReadyQueries on VisaMapReady {
  /// The day shown.
  CalendarDate get date => preview.getOrElse(() => today);

  /// Everything known about places and rules.
  VisaCatalog get catalog => data.catalog;

  /// Whether the filter lets [place] through.
  bool shows(PlaceCode place) =>
      filter.isEmpty || (access[place]?.groups.any(filter.contains) ?? false);

  /// How many places have [status] as their easiest way in. Every place counts
  /// once, so the numbers add up.
  int countOf(AccessStatus status) =>
      access.values.where((answer) => answer.status == status).length;

  /// Places you can enter without an embassy visit, home not counted.
  int get reachable => access.values
      .where(
        (answer) => switch (answer.status) {
          AccessStatus.noVisa ||
          AccessStatus.covered ||
          AccessStatus.onArrival ||
          AccessStatus.online => true,
          AccessStatus.home ||
          AccessStatus.embassy ||
          AccessStatus.restricted ||
          AccessStatus.noData ||
          AccessStatus.notSet => false,
        },
      )
      .length;
}
