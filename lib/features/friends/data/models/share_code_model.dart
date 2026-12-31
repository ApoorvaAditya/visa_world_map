import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/validity.dart';

part 'share_code_model.freezed.dart';
part 'share_code_model.g.dart';

/// What a share code holds. Raw and unvalidated.
@freezed
abstract class ShareCodeModel with _$ShareCodeModel {
  /// Creates a model from raw documents.
  const factory({
    @JsonKey(name: 'd') required List<SharedDocumentModel> documents,
  }) = _ShareCodeModel;

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$ShareCodeModelFromJson(json);
}

/// One document of a share code: no id and no name, only what decides where
/// its holder may travel. The keys are short and part of the wire format.
@freezed
abstract class SharedDocumentModel with _$SharedDocumentModel {
  /// Creates a model from raw fields.
  const factory({
    /// `p` passport, `v` visa, `t` transit visa, `r` residence permit,
    /// `g` permanent residence.
    @JsonKey(name: 'k') required String kind,
    @JsonKey(name: 'c') required String country,
    @JsonKey(name: 'i') required String issued,
    @JsonKey(name: 'e', includeIfNull: false) String? expiry,

    /// Of a visa: `s` single, `m` multiple.
    @JsonKey(name: 'n', includeIfNull: false) String? entries,
  }) = _SharedDocumentModel;

  const new _();

  /// Builds a model from a domain [document]. Cannot fail.
  factory fromDomain(TravelDocument document) => SharedDocumentModel(
    kind: switch (document) {
      Passport() => 'p',
      Visa() => 'v',
      TransitVisa() => 't',
      ResidencePermit() => 'r',
      PermanentResidence() => 'g',
    },
    country: document.issuer.value,
    issued: document.issued.iso,
    expiry: document.expiry.map((date) => date.iso).toNullable(),
    entries: switch (document) {
      Visa(entries: VisaEntries.single) => 's',
      Visa(entries: VisaEntries.multiple) => 'm',
      Passport() ||
      TransitVisa() ||
      ResidencePermit() ||
      PermanentResidence() => null,
    },
  );

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$SharedDocumentModelFromJson(json);

  /// Validates the raw data and gives it [id]. `None` when any field is
  /// invalid.
  Option<TravelDocument> toDomain(UniqueId id) => Option.Do(($) {
    final issuer = $(PlaceCode.create(country).toOption());
    final issued = $(CalendarDate.parse(this.issued).toOption());
    Validity validity() => $(
      Option.fromNullable(expiry)
          .flatMap((raw) => CalendarDate.parse(raw).toOption())
          .flatMap(
            (expiry) =>
                Validity.create(issued: issued, expiry: expiry).toOption(),
          ),
    );
    Visa visa(VisaEntries entries) =>
        Visa(id: id, issuer: issuer, validity: validity(), entries: entries);
    return $(switch ((kind, entries)) {
      ('p', _) => Some(
        TravelDocument.passport(id: id, issuer: issuer, validity: validity()),
      ),
      ('v', 's') => Some(visa(VisaEntries.single)),
      ('v', 'm') => Some(visa(VisaEntries.multiple)),
      ('t', _) => Some(
        TravelDocument.transitVisa(
          id: id,
          issuer: issuer,
          validity: validity(),
        ),
      ),
      ('r', _) => Some(
        TravelDocument.residencePermit(
          id: id,
          issuer: issuer,
          validity: validity(),
        ),
      ),
      ('g', _) => Some(
        TravelDocument.permanentResidence(
          id: id,
          issuer: issuer,
          since: issued,
        ),
      ),
      _ => const None(),
    });
  });
}
