import 'package:freezed_annotation/freezed_annotation.dart';

part 'visa_map_failure.freezed.dart';

/// Every way loading the map can fail.
@freezed
sealed class VisaMapFailure with _$VisaMapFailure {
  /// The bundled file [asset] is missing or cannot be understood.
  const factory unreadableAsset(String asset) = VisaMapUnreadableAsset;
}
