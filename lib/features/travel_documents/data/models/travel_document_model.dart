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
    String? issued,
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
      ResidencePermit() => 'residence_permit',
    },
    issuer: document.issuer.value,
    issued: document.issued.map((date) => date.iso).toNullable(),
    expiry: document.expiry.map((date) => date.iso).toNullable(),
    entries: switch (document) {
      Visa(entries: VisaEntries.single) => 'single',
      Visa(entries: VisaEntries.multiple) => 'multiple',
      Passport() || ResidencePermit() => null,
    },
    duration: switch (document) {
      ResidencePermit(duration: PermitDuration.temporary) => 'temporary',
      ResidencePermit(duration: PermitDuration.permanent) => 'permanent',
      Passport() || Visa() => null,
    },
  );

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$TravelDocumentModelFromJson(json);

  /// `None` when the last day is invalid. A bad day of issue is dropped: it
  /// only says how much time is left, and is no reason to lose the document.
  Option<Validity> _validity() =>
      switch (expiry) {
        null => const Some<Option<CalendarDate>>(None()),
        final String raw => CalendarDate.parse(raw).toOption().map(Option.of),
      }.map(
        (expiry) =>
            Validity.create(
              issued: Option.fromNullable(issued)
                  .flatMap((raw) => CalendarDate.parse(raw).toOption()),
              expiry: expiry,
            ).getOrElse(
              (_) => expiry.match(() => Validity.unknown, Validity.until),
            ),
      );

  /// Validates the raw data. `None` when any field is invalid.
  Option<TravelDocument> toDomain() => Option.Do(($) {
    final id = $(UniqueId.create(this.id).toOption());
    final issuer = $(PlaceCode.create(this.issuer).toOption());
    final validity = $(_validity());
    return $(switch ((kind, entries, duration)) {
      ('passport', _, _) => Some(
        TravelDocument.passport(id: id, issuer: issuer, validity: validity),
      ),
      ('visa', 'single', _) => Some(
        TravelDocument.visa(
          id: id,
          issuer: issuer,
          validity: validity,
          entries: VisaEntries.single,
        ),
      ),
      ('visa', 'multiple', _) => Some(
        TravelDocument.visa(
          id: id,
          issuer: issuer,
          validity: validity,
          entries: VisaEntries.multiple,
        ),
      ),
      ('residence_permit', _, 'temporary') => Some(
        TravelDocument.residencePermit(
          id: id,
          issuer: issuer,
          validity: validity,
          duration: PermitDuration.temporary,
        ),
      ),
      ('residence_permit', _, 'permanent') => Some(
        TravelDocument.residencePermit(
          id: id,
          issuer: issuer,
          validity: validity,
          duration: PermitDuration.permanent,
        ),
      ),
      _ => const None(),
    });
  });
}
