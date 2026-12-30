import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/application/load_visa_map.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/failures/visa_map_failure.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';

part 'visa_map_bloc.freezed.dart';
part 'visa_map_event.dart';
part 'visa_map_state.dart';

/// Combines the rules, the user's documents and a day into the map.
@injectable
class VisaMapBloc extends Bloc<VisaMapEvent, VisaMapState> {
  /// Creates the bloc.
  new(this._loadVisaMap, this._clock) : super(const VisaMapState.loading()) {
    on<VisaMapEvent>(_onEvent, transformer: sequential());
  }

  final LoadVisaMap _loadVisaMap;
  final Clock _clock;

  CalendarDate get _today => CalendarDate.of(_clock.now());

  Future<void> _onEvent(VisaMapEvent event, Emitter<VisaMapState> emit) async {
    final current = state;
    switch (event) {
      case VisaMapStarted():
        final documents = switch (current) {
          VisaMapLoading(:final documents) ||
          VisaMapFailed(:final documents) => documents,
          VisaMapReady(:final view) => view.documents,
        };
        emit(VisaMapState.loading(documents: documents));
        final result = await _loadVisaMap(const NoParams());
        emit(
          result.match(
            (failure) => VisaMapState.failed(failure, documents: documents),
            (data) => VisaMapState.ready(
              MapView.of(data: data, documents: documents, today: _today),
            ),
          ),
        );
      case VisaMapDocumentsChanged(:final documents):
        emit(switch (current) {
          VisaMapLoading() => current.copyWith(documents: documents),
          VisaMapFailed() => current.copyWith(documents: documents),
          VisaMapReady(:final view) => VisaMapState.ready(
            view.withDocuments(documents),
          ),
        });
      case VisaMapFilterToggled(:final status):
        _change(emit, (view) => view.toggling(status));
      case VisaMapFilterCleared():
        _change(emit, (view) => view.unfiltered);
      case VisaMapResumed():
        _change(emit, (view) => view.onDay(_today));
    }
  }

  /// Until the map is there, there is nothing to change about it.
  void _change(
    Emitter<VisaMapState> emit,
    MapView Function(MapView view) change,
  ) {
    if (state case VisaMapReady(:final view)) {
      emit(VisaMapState.ready(change(view)));
    }
  }
}
