import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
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
  const factory everything(Passport passport, IList<PlaceChange> changes) =
      ImpactOnEverything;

  /// It makes a difference for the places in [changes], compared with your
  /// other documents alone. There may be none.
  const factory places(TravelDocument document, IList<PlaceChange> changes) =
      ImpactOnPlaces;

  /// It has expired. The [changes] are what it did on [day], its last day,
  /// compared with the other documents that were valid then. There may be
  /// none.
  const factory past(
    TravelDocument document,
    CalendarDate day,
    IList<PlaceChange> changes,
  ) = ImpactInPast;

  /// Which document.
  TravelDocument get subject => switch (this) {
    ImpactOnEverything(:final passport) => passport,
    ImpactOnPlaces(:final document) => document,
    ImpactInPast(:final document) => document,
  };
}

/// The impact of the document with [id]. `None` when you have none like that.
Option<DocumentImpact> documentImpact(MapView view, UniqueId id) =>
    (_impacts[view.access] ??= {}).putIfAbsent(id, () => _impactOf(view, id));

// The page of a document, the globe and its banner all ask for the same one.
// The answers of a map stay the same object while only its filter changes, and
// take these along when they are gone.
final Expando<Map<UniqueId, Option<DocumentImpact>>> _impacts = Expando();

Option<DocumentImpact> _impactOf(MapView view, UniqueId id) => view.documents
    .where((document) => document.id == id)
    .firstOption
    .map((document) {
      if (document.expiry case Some(value: final day)
          when day.isBefore(view.today)) {
        return DocumentImpact.past(
          document,
          day,
          _differenceOn(day, view, document.id).lock,
        );
      }
      if (document case final Passport passport
          when view.passports.length == 1 &&
              view.passports.contains(passport)) {
        final alone = accessOn(view.today, [passport], view.catalog);
        return DocumentImpact.everything(passport, placesOpenedBy(alone).lock);
      }
      return DocumentImpact.places(
        document,
        _differenceOn(view.today, view, id).lock,
      );
    });

/// What the document with [id] changes on [day], next to the other ones.
List<PlaceChange> _differenceOn(CalendarDate day, MapView view, UniqueId id) {
  final all = day == view.today
      ? view.access.unlockView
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
