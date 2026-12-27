import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'localized_text.freezed.dart';

/// A sentence that comes with the data, in several languages. There is always
/// an English one.
///
/// `copyWith` is disabled: it would let callers drop the English text.
@Freezed(copyWith: false)
abstract class LocalizedText with _$LocalizedText {
  const new _();

  const factory _internal(String english, Map<String, String> byLanguage) =
      _LocalizedText;

  /// `None` when [byLanguage] (language code to text) has no `en`.
  static Option<LocalizedText> create(Map<String, String> byLanguage) =>
      Option.fromNullable(byLanguage['en'])
          .map((english) => LocalizedText._internal(english, byLanguage));

  /// The text in the language with [code], or in English.
  String inLanguage(String code) => byLanguage[code] ?? english;
}
