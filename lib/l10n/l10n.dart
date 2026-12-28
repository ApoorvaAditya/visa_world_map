import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' as legacy;
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/l10n/gen/app_localizations.dart';

export 'package:visa_world_map/l10n/gen/app_localizations.dart';

/// Delegates every app root must use.
///
/// Use this instead of the generated `AppLocalizations.localizationsDelegates`:
/// gen-l10n still emits the deprecated `flutter_localizations` Material and
/// Cupertino delegates, which do not provide localizations for the decoupled
/// `material_ui` / `cupertino_ui` widgets (non-English locales would fail).
const List<LocalizationsDelegate<Object>> appLocalizationsDelegates = [
  AppLocalizations.delegate,
  PlaceNames.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
  // cupertino_native_better draws its bar with the Cupertino library inside
  // Flutter on systems before iOS 26.
  // ignore: deprecated_member_use
  legacy.GlobalCupertinoLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
];

/// Short-hand for the generated [AppLocalizations].
extension AppLocalizationsContext on BuildContext {
  /// Localized strings for the current locale.
  AppLocalizations get l10n => AppLocalizations.of(this);
}
