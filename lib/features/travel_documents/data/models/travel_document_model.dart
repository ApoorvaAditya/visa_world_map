import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/validity.dart';

part 'travel_document_model.freezed.dart';
part 'travel_document_model.g.dart';

/// Storage representation of all documents. Raw and unvalidated.
@freezed
abstract class TravelDocumentsModel with _$TravelDocumentsModel {
  /// Creates a model from raw entries.
  const factory({required List<TravelDocumentModel> documents}) =
      _TravelDocumentsModel;

  const new _();

  /// Builds a model from domain [documents]. Cannot fail.
  factory fromDomain(List<TravelDocument> documents) => TravelDocumentsModel(
    documents: documents.map(TravelDocumentModel.fromDomain).toList(),
  );

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$TravelDocumentsModelFromJson(json);

  /// Validates the raw data. `None` when any document is invalid, or two have
  /// the same id.
  Option<List<TravelDocument>> toDomain() =>
      Option.traverseList(documents, (model) => model.toDomain()).filter(
        (all) => {for (final document in all) document.id}.length == all.length,
      );
}

/// Storage representation of a [TravelDocument]. Raw and unvalidated: which
/// fields are set depends on [kind].
@freezed
abstract class TravelDocumentModel with _$TravelDocumentModel {
  /// Creates a model from raw fields.
  const factory({
    required String id,
    required String kind,
    required String issuer,
    required String issued,
    String? expiry,
    String? entries,
    String? duration,
  }) = _TravelDocumentModel;

  const new _();

  /// Builds a model from a domain [document]. Cannot fail.
  factory fromDomain(TravelDocument document) => TravelDocumentModel(
    id: document.id.value,
    kind: switch (document) {
      Passport() => 'passport',
      Visa() => 'visa',
      TransitVisa() => 'transit_visa',
      ResidencePermit() || PermanentResidence() => 'residence_permit',
    },
    issuer: document.issuer.value,
    issued: document.issued.iso,
    expiry: document.expiry.map((date) => date.iso).toNullable(),
    entries: switch (document) {
      Visa(entries: VisaEntries.single) => 'single',
      Visa(entries: VisaEntries.multiple) => 'multiple',
      Passport() ||
      TransitVisa() ||
      ResidencePermit() ||
      PermanentResidence() => null,
    },
    duration: switch (document) {
      ResidencePermit() => 'temporary',
      PermanentResidence() => 'permanent',
      Passport() || Visa() || TransitVisa() => null,
    },
  );

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$TravelDocumentModelFromJson(json);

  /// Validates the raw data. `None` when any field is invalid.
  Option<TravelDocument> toDomain() => Option.Do(($) {
    final id = $(UniqueId.create(this.id).toOption());
    final issuer = $(PlaceCode.create(this.issuer).toOption());
    final issued = $(CalendarDate.parse(this.issued).toOption());
    Validity validity() => $(
      Option.fromNullable(expiry)
          .flatMap((raw) => CalendarDate.parse(raw).toOption())
          .flatMap(
            (expiry) =>
                Validity.create(issued: issued, expiry: expiry).toOption(),
          ),
    );
    return $(switch ((kind, entries, duration)) {
      ('passport', _, _) => Some(
        TravelDocument.passport(id: id, issuer: issuer, validity: validity()),
      ),
      ('visa', 'single', _) => Some(
        TravelDocument.visa(
          id: id,
          issuer: issuer,
          validity: validity(),
          entries: VisaEntries.single,
        ),
      ),
      ('visa', 'multiple', _) => Some(
        TravelDocument.visa(
          id: id,
          issuer: issuer,
          validity: validity(),
          entries: VisaEntries.multiple,
        ),
      ),
      ('transit_visa', _, _) => Some(
        TravelDocument.transitVisa(
          id: id,
          issuer: issuer,
          validity: validity(),
        ),
      ),
      ('residence_permit', _, 'temporary') => Some(
        TravelDocument.residencePermit(
          id: id,
          issuer: issuer,
          validity: validity(),
        ),
      ),
      ('residence_permit', _, 'permanent') => Some(
        // An older version of the app let you enter an expiry date.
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
