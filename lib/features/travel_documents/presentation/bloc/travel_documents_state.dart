part of 'travel_documents_bloc.dart';

/// State of [TravelDocumentsBloc].
@freezed
sealed class TravelDocumentsState with _$TravelDocumentsState {
  const new _();

  /// Documents have not been loaded yet.
  const factory initial() = TravelDocumentsInitial;

  /// The saved documents could not be read, which is not the same as having
  /// none.
  const factory unavailable(TravelDocumentsFailure failure) =
      TravelDocumentsUnavailable;

  /// The user's [documents], or those of the demo, as [mode] says. [failure]
  /// holds the last failed operation, if any, for the UI to report.
  const factory ready(
    IList<TravelDocument> documents, {
    @Default(None()) Option<TravelDocumentsFailure> failure,
    @Default(DocumentsMode.stored) DocumentsMode mode,
  }) = TravelDocumentsReady;

  /// Whose documents these are. Only [TravelDocumentsReady] can hold a demo's.
  DocumentsMode get documentsMode => switch (this) {
    TravelDocumentsInitial() ||
    TravelDocumentsUnavailable() => DocumentsMode.stored,
    TravelDocumentsReady(:final mode) => mode,
  };
}
