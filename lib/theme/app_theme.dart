import 'package:app_theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/theme/map_colors.dart';

/// Single source of truth for the app's look on every platform.
///
/// - Everything is black, white and grey. Only [MapColors] have a hue, so a
///   colour always means how you get into a place.
/// - Six text sizes, set close like Apple's.
/// - Page transitions, app bar title alignment, scrollbars and tap-target
///   sizes are left to Flutter's platform-aware defaults, so iOS, Android,
///   desktop and web each get native-feeling behaviour.
/// - `VisualDensity.adaptivePlatformDensity` makes desktop and web denser.
/// - High-contrast variants are provided for the OS accessibility setting.
abstract final class AppTheme {
  /// Seed for Material's grey tones. It is grey, like everything they colour.
  static const Color seedColor = Color(0xFF7A828F);

  /// The app's look. It is dark, like the space around the globe.
  static ThemeData standard([MapColors mapColors = MapColors.greenToRed]) =>
      _build(mapColors, contrastLevel: 0);

  /// The same for people who asked their system for more contrast.
  static ThemeData highContrast([MapColors mapColors = MapColors.greenToRed]) =>
      _build(mapColors, contrastLevel: 1);

  static ThemeData _build(
    MapColors mapColors, {
    required double contrastLevel,
  }) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.dark,
      dynamicSchemeVariant: DynamicSchemeVariant.monochrome,
      contrastLevel: contrastLevel,
      // The greys of Apple's dark mode: black pages, and lighter the closer
      // something is.
      surface: MapColors.space,
      surfaceContainerLowest: MapColors.space,
      surfaceContainerLow: const Color(0xFF1C1C1E),
      surfaceContainer: const Color(0xFF242426),
      surfaceContainerHigh: const Color(0xFF2C2C2E),
      surfaceContainerHighest: const Color(0xFF3A3A3C),
      onSurface: const Color(0xFFFFFFFF),
      onSurfaceVariant: contrastLevel > 0
          ? const Color(0xFFFFFFFF)
          : const Color(0xFFA8A8AE),
    );
    return ThemeData(
      colorScheme: colorScheme,
      textTheme: _textTheme,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 50),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: _textTheme.titleMedium,
        ),
      ),
      splashFactory: NoSplash.splashFactory,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      extensions: [...appDesignTokens, AppMapTokens.regular, mapColors],
    );
  }

  static const TextTheme _textTheme = TextTheme(
    displaySmall: _display,
    headlineMedium: _headline,
    headlineSmall: _headline2,
    titleLarge: _title,
    titleMedium: _title,
    titleSmall: _title,
    bodyLarge: _title2,
    bodyMedium: _body,
    labelLarge: _body2,
    bodySmall: _small,
    labelMedium: _small,
    labelSmall: _small,
  );

  static const TextStyle _display = TextStyle(
    fontSize: 60,
    height: 1,
    letterSpacing: -1.8,
    fontWeight: FontWeight.w700,
    fontFeatures: [FontFeature.tabularFigures()],
  );
  static const TextStyle _headline = TextStyle(
    fontSize: 28,
    height: 1.15,
    letterSpacing: -0.4,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle _headline2 = TextStyle(
    fontSize: 22,
    height: 1.2,
    letterSpacing: -0.3,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle _title = TextStyle(
    fontSize: 17,
    height: 1.3,
    letterSpacing: -0.4,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle _title2 = TextStyle(
    fontSize: 17,
    height: 1.35,
    letterSpacing: -0.4,
    fontWeight: FontWeight.w400,
  );
  static const TextStyle _body = TextStyle(
    fontSize: 15,
    height: 1.35,
    letterSpacing: -0.2,
    fontWeight: FontWeight.w400,
  );
  static const TextStyle _body2 = TextStyle(
    fontSize: 15,
    height: 1.3,
    letterSpacing: -0.2,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle _small = TextStyle(
    fontSize: 13,
    height: 1.35,
    letterSpacing: -0.1,
    fontWeight: FontWeight.w400,
  );
}
