import 'package:diacritic/diacritic.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:l10n_countries/l10n_countries.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// Names of places in one language.
///
/// They come from `l10n_countries` (Unicode CLDR). The app names the few
/// places without an ISO code itself.
final class PlaceNames {
  /// Creates the names for [locale].
  new(this.locale);

  /// Makes the names available as `context.placeNames`.
  static const LocalizationsDelegate<PlaceNames> delegate =
      _PlaceNamesDelegate();

  /// The language.
  final Locale locale;

  final _names = <PlaceCode, String>{};
  final _folded = <PlaceCode, String>{};
  final _keys = <PlaceCode, List<String>>{};

  /// Name of [code]; the code itself when nothing names it.
  String nameOf(PlaceCode code) => _names.putIfAbsent(code, () {
    final l10n = lookupAppLocalizations(Locale(locale.languageCode));
    return switch (code.value) {
      'XAB' => l10n.placeAbkhazia,
      'XAD' => l10n.placeAkrotiriDhekelia,
      'XNC' => l10n.placeNorthernCyprus,
      'XSL' => l10n.placeSomaliland,
      'XSO' => l10n.placeSouthOssetia,
      'XTR' => l10n.placeTransnistria,
      final iso =>
        CountriesLocaleMapper()
                .localize(
                  {iso},
                  mainLocale: locale.languageCode,
                  fallbackLocale: 'en',
                )
                .values
                .firstOrNull ??
            iso,
    };
  });

  /// Whether [query] finds [place]: by its name in this language, or by an
  /// English one. Accents and capitals do not matter.
  bool matches(Place place, String query) =>
      matchesFolded(place, foldForSearch(query));

  /// [matches] for [wanted] that already went through [foldForSearch], so
  /// that a search through every place folds what was typed only once.
  bool matchesFolded(Place place, String wanted) => _keys
      .putIfAbsent(
        place.code,
        () => [
          _foldedName(place.code),
          for (final name in place.searchNames) foldForSearch(name),
        ],
      )
      .any((name) => startsAWord(name, wanted));

  /// [codes] in alphabetical order.
  List<PlaceCode> sorted(Iterable<PlaceCode> codes) =>
      codes.toList()..sort((a, b) => _foldedName(a).compareTo(_foldedName(b)));

  /// The name of [code] as [foldForSearch] makes it, worked out once: sorting
  /// compares every name many times, on every key that is typed.
  String _foldedName(PlaceCode code) =>
      _folded.putIfAbsent(code, () => foldForSearch(nameOf(code)));
}

/// [text] in lower case and without accents, to compare what people type.
String foldForSearch(String text) =>
    removeDiacritics(text.trim()).toLowerCase().replaceAll('’', "'");

/// Whether a word of [text] starts with [wanted], both from [foldForSearch].
/// "land" is not a way to find Iceland.
bool startsAWord(String text, String wanted) =>
    text.startsWith(wanted) || text.contains(' $wanted');

class _PlaceNamesDelegate extends LocalizationsDelegate<PlaceNames> {
  const new();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations.delegate.isSupported(locale);

  @override
  Future<PlaceNames> load(Locale locale) =>
      SynchronousFuture(PlaceNames(locale));

  @override
  bool shouldReload(_PlaceNamesDelegate old) => false;
}

/// Reads [PlaceNames] from a [BuildContext].
extension PlaceNamesContext on BuildContext {
  /// Names of places in the language of the app.
  PlaceNames get placeNames =>
      Localizations.of<PlaceNames>(this, PlaceNames) ??
      PlaceNames(Localizations.localeOf(this));
}
