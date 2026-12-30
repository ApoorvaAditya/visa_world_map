import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/travel_documents/application/delete_travel_document.dart';
import 'package:visa_world_map/features/travel_documents/application/get_travel_documents.dart';
import 'package:visa_world_map/features/travel_documents/application/save_travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';

part 'travel_documents_bloc.freezed.dart';
part 'travel_documents_event.dart';
part 'travel_documents_state.dart';

/// The user's travel documents, provided above the router because both the
/// map and the document form use them.
///
/// Once loaded it is always [TravelDocumentsReady]: a failure keeps the last
/// good documents and exposes the failure for the UI to report. Until then a
/// failure leaves it [TravelDocumentsUnavailable].
@injectable
class TravelDocumentsBloc
    extends Bloc<TravelDocumentsEvent, TravelDocumentsState> {
  /// Creates the bloc. Dispatch [TravelDocumentsEvent.started] to load.
  new(
    this._getTravelDocuments,
    this._saveTravelDocument,
    this._deleteTravelDocument,
  ) : super(const TravelDocumentsState.initial()) {
    on<TravelDocumentsEvent>(_onEvent, transformer: sequential());
  }

  final GetTravelDocuments _getTravelDocuments;
  final SaveTravelDocument _saveTravelDocument;
  final DeleteTravelDocument _deleteTravelDocument;

  Future<void> _onEvent(
    TravelDocumentsEvent event,
    Emitter<TravelDocumentsState> emit,
  ) => switch (event) {
    TravelDocumentsStarted() => _apply(
      _getTravelDocuments(const NoParams()),
      emit,
    ),
    TravelDocumentsSaved(:final document) => _apply(
      _saveTravelDocument(document),
      emit,
    ),
    TravelDocumentsDeleted(:final id) => _apply(
      _deleteTravelDocument(id),
      emit,
    ),
  };

  Future<void> _apply(
    Future<Either<TravelDocumentsFailure, List<TravelDocument>>> result,
    Emitter<TravelDocumentsState> emit,
  ) async {
    final previous = state;
    emit(
      (await result).match(
        (failure) => switch (previous) {
          TravelDocumentsInitial() || TravelDocumentsUnavailable() =>
            TravelDocumentsState.unavailable(failure),
          TravelDocumentsReady(:final documents) => TravelDocumentsState.ready(
            documents,
            failure: Some(failure),
          ),
        },
        (documents) => TravelDocumentsState.ready(documents.lock),
      ),
    );
  }
}
