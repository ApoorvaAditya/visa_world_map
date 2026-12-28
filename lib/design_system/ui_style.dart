import 'package:cupertino_native_better/cupertino_native_better.dart'
    show PlatformVersion;
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// Which control vocabulary the app renders with.
///
/// A closed set: every adaptive widget switches over it exhaustively, so a
/// new style is a compile error everywhere until it is handled.
enum UiStyle {
  /// Material 3, drawn by Flutter (Android, Windows, Linux).
  material,

  /// Apple's native controls: Liquid Glass on iOS 26+ / macOS 26+, the
  /// matching system controls on earlier versions.
  apple,

  /// Apple's look, drawn by Flutter. For the web, where native views cannot be
  /// embedded in a page.
  appleDrawn;

  /// The style for [platform]. On the web it is always [appleDrawn].
  static UiStyle forPlatform(TargetPlatform platform, {bool isWeb = kIsWeb}) {
    if (isWeb) return UiStyle.appleDrawn;
    return switch (platform) {
      TargetPlatform.iOS || TargetPlatform.macOS => UiStyle.apple,
      TargetPlatform.android ||
      TargetPlatform.fuchsia ||
      TargetPlatform.linux ||
      TargetPlatform.windows => UiStyle.material,
    };
  }

  /// The style for the current theme's platform (overridable in tests via
  /// `ThemeData.platform`), or that of a [UiStyleOverride].
  static UiStyle of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<UiStyleOverride>()?.style ??
      forPlatform(Theme.of(context).platform);
}

/// Whether the system has a tab bar that floats: iOS 26 and later, and macOS.
/// The package would squeeze the flat bar of an older iPhone into its place.
bool get hasNativeTabBar =>
    debugHasNativeTabBar ?? PlatformVersion.shouldUseNativeControls;

/// Replaces [hasNativeTabBar] in tests, which would otherwise depend on the
/// computer they run on.
@visibleForTesting
bool? debugHasNativeTabBar;

/// Gives everything below it another style, such as the one of the web in a
/// test.
class UiStyleOverride extends InheritedWidget {
  /// Creates the override.
  const new({required this.style, required super.child, super.key});

  /// The style.
  final UiStyle style;

  @override
  bool updateShouldNotify(UiStyleOverride oldWidget) =>
      style != oldWidget.style;
}
