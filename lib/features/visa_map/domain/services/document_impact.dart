import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';
import 'package:visa_world_map/features/visa_map/domain/services/access_on.dart';

part 'document_impact.freezed.dart';

/// What one of your documents does for you today.
@freezed
sealed class DocumentImpact with _$DocumentImpact {
  const new _();

  /// Everything: it is your only valid passport, and nothing counts without
  /// one. The [changes] are the places where it lets you in by itself, without
  /// a visit to an embassy, and its own country.
  const factory everything(Passport passport, List<PlaceChange> changes) =
      ImpactOnEverything;

  /// It makes a difference for the places in [changes], compared with your
  /// other documents alone. There may be none.
  const factory places(TravelDocument document, List<PlaceChange> changes) =
      ImpactOnPlaces;

  /// It has expired. The [changes] are what it did on [day], its last day,
  /// compared with the other documents that were valid then. There may be
  /// none.
  const factory past(
    TravelDocument document,
    CalendarDate day,
    List<PlaceChange> changes,
  ) = ImpactInPast;

  /// Which document.
  TravelDocument get subject => switch (this) {
    ImpactOnEverything(:final passport) => passport,
    ImpactOnPlaces(:final document) => document,
    ImpactInPast(:final document) => document,
  };
}

/// The impact of the document with [id]. `None` when you have none like that.
Option<DocumentImpact> documentImpact(
  MapView view,
  UniqueId id,
) => view.documents.where((document) => document.id == id).firstOption.map((
  document,
) {
  if (document.expiry case Some(value: final day)
      when day.isBefore(view.today)) {
    return DocumentImpact.past(
      document,
      day,
      _differenceOn(day, view, document.id),
    );
  }
  if (document case final Passport passport
      when view.passports.length == 1 && view.passports.contains(passport)) {
    final alone = accessOn(view.today, [passport], view.catalog);
    return DocumentImpact.everything(passport, [
      for (final MapEntry(key: place, value: after) in alone.entries)
        if (after.status.isReachable)
          ?PlaceChange.between(
            place,
            before: PlaceAccess.notSet,
            after: after,
          ).toNullable(),
    ]);
  }
  return DocumentImpact.places(document, _differenceOn(view.today, view, id));
});

/// What the document with [id] changes on [day], next to the other ones.
List<PlaceChange> _differenceOn(CalendarDate day, MapView view, UniqueId id) {
  final all = day == view.today
      ? view.access
      : accessOn(day, view.documents, view.catalog);
  final without = accessOn(day, [
    for (final other in view.documents)
      if (other.id != id) other,
  ], view.catalog);
  return [
    for (final MapEntry(key: place, value: after) in all.entries)
      if (without[place] case final before?)
        ?PlaceChange.between(place, before: before, after: after).toNullable(),
  ];
}
