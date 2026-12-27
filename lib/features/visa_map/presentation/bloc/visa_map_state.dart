part of 'visa_map_bloc.dart';

/// State of the map.
@freezed
sealed class VisaMapState with _$VisaMapState {
  /// The bundled data is being read.
  const factory loading({
    @Default(<TravelDocument>[]) List<TravelDocument> documents,
  }) = VisaMapLoading;

  /// The bundled data could not be read.
  const factory failed(
    VisaMapFailure failure, {
    required List<TravelDocument> documents,
  }) = VisaMapFailed;

  /// Everything is known.
  const factory ready(MapView view) = VisaMapReady;
}
