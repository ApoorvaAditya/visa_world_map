import 'package:freezed_annotation/freezed_annotation.dart';

part 'exchange_failure.freezed.dart';

/// Why a code could not leave or reach the app.
@freezed
sealed class ExchangeFailure with _$ExchangeFailure {
  /// The system could not share the text.
  const factory sharing() = ExchangeSharingFailure;

  /// The clipboard could not be read.
  const factory clipboard() = ExchangeClipboardFailure;
}
