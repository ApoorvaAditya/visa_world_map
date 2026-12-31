import 'package:freezed_annotation/freezed_annotation.dart';

part 'share_code_failure.freezed.dart';

/// Why a text gives no documents.
@freezed
sealed class ShareCodeFailure with _$ShareCodeFailure {
  /// There is no code in the text.
  const factory noCode() = ShareCodeMissingFailure;

  /// The code is incomplete or was changed, or the text is far too long.
  const factory damaged() = ShareCodeDamagedFailure;

  /// A newer version of the app wrote the code.
  const factory newerVersion() = ShareCodeNewerFailure;

  /// The code holds no documents.
  const factory noDocuments() = ShareCodeEmptyFailure;
}
