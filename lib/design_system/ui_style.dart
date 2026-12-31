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

  /// The style of the round buttons at the top of a drawer: [of] without a
  /// [UiStyleOverride.buttons].
  static UiStyle ofButtons(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<UiStyleOverride>()?.buttons ??
      of(context);
}

/// Whether Apple's own controls are used: on iOS 26 and later, and on macOS.
/// Otherwise the package draws flat ones, which need another size, and its tab
/// bar does not fit where the floating one goes.
bool get hasNativeControls =>
    debugHasNativeControls ?? PlatformVersion.shouldUseNativeControls;

/// Replaces [hasNativeControls] in tests, which would otherwise depend on the
/// computer they run on.
@visibleForTesting
bool? debugHasNativeControls;

/// Gives everything below it another style, such as the one of the web in a
/// test.
class UiStyleOverride extends InheritedWidget {
  /// Creates the override.
  const new({
    required this.style,
    required super.child,
    this.buttons,
    super.key,
  });

  /// The style.
  final UiStyle style;

  /// The style of the round buttons at the top of a drawer, [style] without it.
  final UiStyle? buttons;

  @override
  bool updateShouldNotify(UiStyleOverride oldWidget) =>
      style != oldWidget.style || buttons != oldWidget.buttons;
}
