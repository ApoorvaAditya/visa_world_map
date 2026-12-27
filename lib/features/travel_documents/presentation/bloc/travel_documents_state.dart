part of 'travel_documents_bloc.dart';

/// State of [TravelDocumentsBloc].
@freezed
sealed class TravelDocumentsState with _$TravelDocumentsState {
  /// Documents have not been loaded yet.
  const factory initial() = TravelDocumentsInitial;

  /// The user's [documents]. [failure] holds the last failed operation, if
  /// any, for the UI to report.
  const factory ready(
    List<TravelDocument> documents, {
    @Default(None()) Option<TravelDocumentsFailure> failure,
  }) = TravelDocumentsReady;
}
