import 'dart:math';

import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNSymbol, CNTabBar, CNTabBarItem;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:visa_world_map/design_system/adaptive_buttons.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/ui_style.dart';
import 'package:visa_world_map/theme/theme_context.dart';

// The only file that knows `liquid_glass_widgets` (ADR 0016). Glass is for
// controls that float; what people read lies on an opaque sheet or panel.
//
// On Apple platforms the glass is Apple's own, because only that follows what
// the user chose in the system settings: Reduce Transparency, and how clear or
// tinted Liquid Glass is. Flutter cannot read either.

/// Prepares glass for everything below it. Goes around the whole app.
class GlassScope extends StatelessWidget {
  /// Creates the scope.
  const new({required this.child, super.key});

  /// The app.
  final Widget child;

  @override
  Widget build(BuildContext context) => LiquidGlassWidgets.wrap(
    theme: const GlassThemeData.ios27(),
    // The app's theme, not the device's: the user can choose another one.
    brightnessResolver: Theme.maybeBrightnessOf,
    child: child,
  );
}

/// How far a [GlassSheet] is pulled up.
enum SheetHeight {
  /// Only its top edge shows.
  peek,

  /// It shares the screen with what is behind it.
  half,

  /// It fills the screen.
  full,
}

/// Asks the [GlassSheet] around the sender for another height. Without a
/// sheet around it, nothing happens.
class SheetHeightRequest extends Notification {
  /// Asks for [height].
  const new(this.height);

  /// The height to move to.
  final SheetHeight height;
}

/// A sheet that always covers the bottom of [behind] and can be pulled up.
class GlassSheet extends HookWidget {
  /// Creates the sheet.
  const new({
    required this.behind,
    required this.child,
    required this.handleLabel,
    required this.heightLabelOf,
    this.showing,
    super.key,
  });

  /// Part of the height that [SheetHeight.half] covers.
  static const double halfFraction = 0.5;

  /// How many pixels [SheetHeight.peek] covers.
  static const double peekHeight = 188;

  static const double _fullFraction = 0.86;

  /// What the sheet lies on, for the height the sheet rests at.
  final Widget Function(SheetHeight height) behind;

  /// Content of the sheet.
  final Widget child;

  /// What screen readers call the size of the sheet. They can change it.
  final String handleLabel;

  /// What screen readers call each height.
  final String Function(SheetHeight height) heightLabelOf;

  /// What the sheet is about. When it changes, a sheet that only peeks comes
  /// up so the new content can be seen.
  final Object? showing;

  @override
  Widget build(BuildContext context) {
    final controller = useMemoized(GlassModalSheetController.new);
    final height = useState(SheetHeight.half);
    void moveTo(SheetHeight height) => controller.snapToState(switch (height) {
      SheetHeight.peek => GlassSheetState.peek,
      SheetHeight.half => GlassSheetState.half,
      SheetHeight.full => GlassSheetState.full,
    }, animate: !MediaQuery.disableAnimationsOf(context));
    useEffect(() {
      if (showing != null && controller.currentState == GlassSheetState.peek) {
        moveTo(SheetHeight.half);
      }
      return null;
    }, [showing]);
    return GlassModalSheetScaffold(
      controller: controller,
      mode: GlassSheetMode.persistent,
      detents: const {
        GlassSheetDetent.small,
        GlassSheetDetent.medium,
        GlassSheetDetent.large,
      },
      halfSize: halfFraction,
      // Stays below the settings button.
      fullSize: _fullFraction,
      peekSize: peekHeight,
      // Glass here would also lose touches on iOS: the globe is a native view,
      // the blur over it is another one, and it goes away when the sheet is
      // full. A finger that is still down on it is never reported as lifted.
      surfaceStyle: GlassSurfaceStyle.solid,
      expandedColor: context.colorScheme.surfaceContainerLow,
      expandedDarkColor: context.colorScheme.surfaceContainerLow,
      // Its own handle tells screen readers, in English, that the sheet can
      // be dismissed. This one cannot.
      showDragIndicator: false,
      onStateChanged: (state) => height.value = switch (state) {
        GlassSheetState.hidden || GlassSheetState.peek => SheetHeight.peek,
        GlassSheetState.half => SheetHeight.half,
        GlassSheetState.full => SheetHeight.full,
      },
      body: behind(height.value),
      sheet: NotificationListener<SheetHeightRequest>(
        onNotification: (request) {
          moveTo(request.height);
          return true;
        },
        // The package pulls the sheet up whenever something in it gets focus,
        // and a navigator focuses itself when it opens. With its focus
        // attached outside the sheet, only [SheetHeightRequest] moves it.
        child: Focus(
          parentNode: FocusScope.of(context),
          canRequestFocus: false,
          skipTraversal: true,
          child: _OverGlobe(
            child: Material(
              type: MaterialType.transparency,
              child: Stack(
                children: [
                  Positioned.fill(child: _OnScreen(child: child)),
                  PositionedDirectional(
                    start: 0,
                    end: 0,
                    child: _Handle(
                      label: handleLabel,
                      labelOf: heightLabelOf,
                      height: height.value,
                      onChanged: moveTo,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// When full, the sheet sinks below the edge of the screen to hide its lower
/// corners. This keeps [child] above that edge.
class _OnScreen extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final full = MediaQuery.sizeOf(context).height * GlassSheet._fullFraction;
    return LayoutBuilder(
      builder: (context, constraints) => Padding(
        padding: EdgeInsets.only(bottom: max(0, constraints.maxHeight - full)),
        child: child,
      ),
    );
  }
}

/// In browsers the globe is a page of its own that would take every tap, also
/// those on what floats over it.
class _OverGlobe extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      kIsWeb ? PointerInterceptor(child: child) : child;
}

/// Shows that the sheet can be dragged. For screen readers it is a control
/// with a value that they can raise and lower.
class _Handle extends StatelessWidget {
  const new({
    required this.label,
    required this.labelOf,
    required this.height,
    required this.onChanged,
  });

  final String label;
  final String Function(SheetHeight height) labelOf;
  final SheetHeight height;
  final ValueChanged<SheetHeight> onChanged;

  @override
  Widget build(BuildContext context) {
    final higher = SheetHeight.values.elementAtOrNull(height.index + 1);
    final lower = height == SheetHeight.peek
        ? null
        : SheetHeight.values[height.index - 1];
    return Semantics(
      container: true,
      label: label,
      value: labelOf(height),
      increasedValue: higher == null ? null : labelOf(higher),
      decreasedValue: lower == null ? null : labelOf(lower),
      onIncrease: higher == null ? null : () => onChanged(higher),
      onDecrease: lower == null ? null : () => onChanged(lower),
      child: CallbackShortcuts(
        bindings: {
          if (higher != null)
            const SingleActivator(LogicalKeyboardKey.arrowUp): () =>
                onChanged(higher),
          if (lower != null)
            const SingleActivator(LogicalKeyboardKey.arrowDown): () =>
                onChanged(lower),
        },
        child: Focus(
          child: Builder(
            builder: (context) => IgnorePointer(
              // Hides what scrolls below it.
              child: Container(
                height: 20,
                color: context.colorScheme.surfaceContainerLow,
                child: Center(
                  child: DecoratedBox(
                    decoration: ShapeDecoration(
                      shape: const StadiumBorder(),
                      color: Focus.of(context).hasPrimaryFocus
                          ? context.colorScheme.primary
                          : context.colorScheme.outline,
                    ),
                    child: const SizedBox(width: 36, height: 5),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// An opaque panel with [child] on it, like a [GlassSheet] that does not move.
class SolidPanel extends StatelessWidget {
  /// Creates a panel.
  const new({required this.child, this.radius = 28, super.key});

  /// Content of the panel.
  final Widget child;

  /// Radius of the corners.
  final double radius;

  @override
  Widget build(BuildContext context) => _OverGlobe(
    child: Material(
      color: context.colorScheme.surfaceContainerLow,
      shape: RoundedSuperellipseBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    ),
  );
}

/// A round glass button with an icon.
class GlassIconButton extends StatelessWidget {
  /// Creates a button.
  const new({
    required this.icon,
    required this.label,
    required this.onPressed,
    super.key,
  });

  /// The icon.
  final AppIcon icon;

  /// Screen reader label and tooltip.
  final String label;

  /// Called on tap.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => switch (UiStyle.of(context)) {
    UiStyle.apple => AdaptiveIconButton(
      icon: icon,
      label: label,
      onPressed: onPressed,
    ),
    UiStyle.material => Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: _OverGlobe(
        child: GlassButton(
          icon: Icon(icon.material),
          iconColor: context.colorScheme.onSurface,
          label: label,
          width: 48,
          height: 48,
          quality: GlassQuality.standard,
          settings: _tinted(context),
          onTap: onPressed,
        ),
      ),
    ),
  };
}

/// Tabs in a floating bar of glass, with a round button for [action] next to
/// it.
class GlassTabs<T extends Enum> extends StatelessWidget {
  /// Creates the tabs.
  new({
    required this.values,
    required this.selected,
    required this.labelOf,
    required this.iconOf,
    required this.onChanged,
    required this.action,
    required this.actionLabel,
    required this.onAction,
    super.key,
  }) : assert(values.contains(selected), 'selected must be in values');

  /// Height of the bar with the space around it.
  static const double height = 94;

  /// In points of a font: the symbols come out a little larger.
  static const double _nativeIconSize = 15;

  /// The choices.
  final List<T> values;

  /// The current choice.
  final T selected;

  /// Text of a choice.
  final String Function(T value) labelOf;

  /// Icon of a choice.
  final AppIcon Function(T value) iconOf;

  /// Called with the new choice.
  final ValueChanged<T> onChanged;

  /// Icon of the round button.
  final AppIcon action;

  /// Screen reader label of the round button.
  final String actionLabel;

  /// Called when the round button is tapped.
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    // What scrolls below fades out, so it does not compete with the labels.
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0, 0.55],
          colors: [
            scheme.surfaceContainerLow.withValues(alpha: 0),
            scheme.surfaceContainerLow,
          ],
        ),
      ),
      child: switch (UiStyle.of(context)) {
        UiStyle.apple => Padding(
          // The native bar brings its own space.
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: _native(scheme),
        ),
        UiStyle.material => MediaQuery.withClampedTextScaling(
          // As in Apple's tab bars, the bar does not grow with the text.
          maxScaleFactor: 1.2,
          child: _drawn(context, scheme),
        ),
      },
    );
  }

  Widget _native(ColorScheme scheme) => CNTabBar(
    items: [
      for (final value in values)
        CNTabBarItem(
          label: labelOf(value),
          icon: CNSymbol(iconOf(value).sfSymbol, size: _nativeIconSize),
        ),
      CNTabBarItem(
        semanticLabel: actionLabel,
        icon: CNSymbol(action.sfSymbol, size: _nativeIconSize),
        onPressed: onAction,
      ),
    ],
    split: true,
    tint: scheme.onSurface,
    currentIndex: values.indexOf(selected),
    onTap: (index) => onChanged(values[index]),
  );

  Widget _drawn(BuildContext context, ColorScheme scheme) {
    final style = context.textTheme.labelSmall?.copyWith(
      fontSize: 11,
      fontWeight: FontWeight.w600,
    );
    return GlassTabBar.bottom(
      tabs: [
        for (final value in values)
          GlassTab(icon: Icon(iconOf(value).material), label: labelOf(value)),
      ],
      selectedIndex: values.indexOf(selected),
      onTabSelected: (index) => onChanged(values[index]),
      extraButton: GlassTabBarExtraButton(
        icon: Icon(action.material),
        label: actionLabel,
        onTap: onAction,
        iconColor: scheme.onSurface,
      ),
      quality: GlassQuality.standard,
      settings: _tinted(context),
      indicatorColor: scheme.onSurface.withValues(alpha: 0.16),
      horizontalPadding: 16,
      verticalPadding: 16,
      iconSize: 21,
      iconLabelSpacing: 2,
      selectedIconColor: scheme.onSurface,
      selectedLabelColor: scheme.onSurface,
      unselectedIconColor: scheme.onSurfaceVariant,
      unselectedLabelColor: scheme.onSurfaceVariant,
      selectedLabelStyle: style,
      unselectedLabelStyle: style,
    );
  }
}

LiquidGlassSettings _tinted(BuildContext context) => LiquidGlassSettings(
  glassColor: context.colorScheme.surfaceContainerHigh.withValues(alpha: 0.8),
  blur: 12,
);
