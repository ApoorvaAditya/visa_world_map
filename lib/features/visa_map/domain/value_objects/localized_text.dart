import 'package:fast_immutable_collections/fast_immutable_collections.dart';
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

  /// [others] has every language but English.
  const factory _internal(String english, IMap<String, String> others) =
      _LocalizedText;

  /// `None` when [byLanguage] (language code to text) has no `en`, or a text
  /// is blank.
  static Option<LocalizedText> create(Map<String, String> byLanguage) =>
      Option.fromNullable(byLanguage['en'])
          .filter((_) => byLanguage.values.every((t) => t.trim().isNotEmpty))
          .map(
            (english) => LocalizedText._internal(
              english,
              (Map.of(byLanguage)..remove('en')).lock,
            ),
          );

  /// The text in the language with [code], or in English.
  String inLanguage(String code) => others[code] ?? english;
}
