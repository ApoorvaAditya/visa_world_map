import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/localized_text.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/stay.dart';

part 'ease_suggestions.freezed.dart';

/// A document of yours and its last day.
typedef EndingDocument = ({EntryDocument document, CalendarDate lastDay});

/// Documents that would make a place easier to enter.
@freezed
abstract class EaseSuggestion with _$EaseSuggestion {
  /// Creates a suggestion.
  const factory({
    /// How easy it would be.
    required AccessStatus status,
    required Option<Stay> stay,
    required NonEmptyList<Issuer> issuers,
    required NonEmptyList<AcceptedDocument> accepts,
    required RequiredValidity validity,
    required Option<LocalizedText> condition,

    /// The document of yours that would do if it did not end so soon.
    required Option<EndingDocument> tooShort,
  }) = _EaseSuggestion;
  const new _();

  /// What is left of it next to a comparison of new visas: the permits that
  /// would do. All of it when a document of yours only ends too soon, and
  /// `None` when it is about new visas alone.
  Option<EaseSuggestion> get besidesNewVisas => tooShort.isSome()
      ? Some(this)
      : NonEmptyList.fromList([
          for (final document in accepts.items)
            if (switch (document) {
              AcceptedDocument.singleVisa ||
              AcceptedDocument.multipleVisa => false,
              AcceptedDocument.temporaryPermit ||
              AcceptedDocument.permanentPermit => true,
            })
              document,
        ]).map((permits) => copyWith(accepts: permits));
}

/// What would make [place] easier to enter than [current], easiest first.
/// Empty without a valid passport.
List<EaseSuggestion> easeSuggestions({
  required PlaceCode place,
  required AccessStatus current,
  required CalendarDate date,
  required Iterable<TravelDocument> documents,
  required VisaCatalog catalog,
}) {
  final passports = documents
      .whereType<Passport>()
      .where((passport) => passport.isValidOn(date))
      .toList();
  if (passports.isEmpty) return const [];
  final suggestions = <EaseSuggestion>{
    for (final passport in passports)
      for (final perk
          in catalog.passports[passport.issuer]?.perks[place] ?? const <Perk>[])
        EaseSuggestion(
          status: perk.option.type.status,
          stay: perk.option.stay,
          issuers: perk.issuers,
          accepts: perk.accepts,
          validity: perk.validity,
          condition: perk.option.condition,
          tooShort: documents
              .whereType<EntryDocument>()
              .where(
                (document) =>
                    catalog.accepts(perk, document) && document.isValidOn(date),
              )
              .firstOption
              .flatMap(
                (document) => document.expiry.map(
                  (day) => (document: document, lastDay: day),
                ),
              ),
        ),
    for (final rule in catalog.coverage)
      if (rule.covers.items.contains(place))
        EaseSuggestion(
          status: AccessStatus.covered,
          stay: const None(),
          issuers: rule.issuers,
          accepts: _anyDocument,
          validity: const RequiredValidity.onTheDay(),
          condition: const None(),
          tooShort: const None(),
        ),
  };
  return suggestions
      .where((suggestion) => suggestion.status.isEasierThan(current))
      .toList()
      .sortWith((suggestion) => suggestion.status.index, Order.orderInt);
}

final NonEmptyList<AcceptedDocument> _anyDocument = NonEmptyList.of(
  AcceptedDocument.singleVisa,
  const [
    AcceptedDocument.multipleVisa,
    AcceptedDocument.temporaryPermit,
    AcceptedDocument.permanentPermit,
  ],
);
