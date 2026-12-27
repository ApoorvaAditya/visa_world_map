import 'package:flutter/foundation.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/theme/theme_context.dart';

// The only file that knows `liquid_glass_widgets` (ADR 0016). Glass is for
// what floats over the map. Text on it stays readable because the glass is
// tinted with the surface colour.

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

/// The full effect costs too much on Android's wide range of GPUs, and web
/// always uses the simple one.
GlassQuality get _quality => switch (defaultTargetPlatform) {
  _ when kIsWeb => GlassQuality.standard,
  TargetPlatform.iOS || TargetPlatform.macOS => GlassQuality.premium,
  TargetPlatform.android ||
  TargetPlatform.fuchsia ||
  TargetPlatform.linux ||
  TargetPlatform.windows => GlassQuality.standard,
};

LiquidGlassSettings _tinted(BuildContext context) => LiquidGlassSettings(
  glassColor: context.colorScheme.surface.withValues(
    // Browsers cannot blur the globe behind the panel.
    alpha: kIsWeb ? 0.93 : 0.62,
  ),
  blur: 18,
);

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

/// A glass sheet that always covers the bottom of [behind] and can be pulled
/// up.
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
  static const double peekHeight = 128;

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
      fullSize: 0.86,
      peekSize: peekHeight,
      quality: _quality,
      settings: _tinted(context),
      // The globe is a native view, which glass can only blur.
      platformViewBackdrop: true,
      expandedColor: context.colorScheme.surface,
      expandedDarkColor: context.colorScheme.surface,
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
                  Positioned.fill(child: child),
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
      child: IgnorePointer(
        child: SizedBox(
          height: 20,
          child: Center(
            child: DecoratedBox(
              decoration: ShapeDecoration(
                shape: const StadiumBorder(),
                color: context.colorScheme.outline,
              ),
              child: const SizedBox(width: 36, height: 5),
            ),
          ),
        ),
      ),
    );
  }
}

/// A floating piece of glass with [child] on it.
class GlassPanel extends StatelessWidget {
  /// Creates a panel.
  const new({required this.child, this.radius = 28, super.key});

  /// Content of the panel.
  final Widget child;

  /// Radius of the corners.
  final double radius;

  @override
  Widget build(BuildContext context) => _OverGlobe(
    child: GlassContainer(
      shape: LiquidRoundedSuperellipse(borderRadius: radius),
      quality: _quality,
      settings: _tinted(context),
      platformViewBackdrop: true,
      clipBehavior: Clip.antiAlias,
      child: Material(type: MaterialType.transparency, child: child),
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
  Widget build(BuildContext context) => Tooltip(
    message: label,
    excludeFromSemantics: true,
    child: _OverGlobe(
      child: GlassButton(
        icon: Icon(icon.material),
        iconColor: context.colorScheme.onSurface,
        label: label,
        width: 48,
        height: 48,
        quality: _quality,
        settings: _tinted(context),
        platformViewBackdrop: true,
        onTap: onPressed,
      ),
    ),
  );
}

/// Tabs on glass: picks one of a few [values].
class GlassTabs<T extends Enum> extends StatelessWidget {
  /// Creates the tabs.
  const new({
    required this.values,
    required this.selected,
    required this.labelOf,
    required this.onChanged,
    super.key,
  });

  /// The choices.
  final List<T> values;

  /// The current choice.
  final T selected;

  /// Text of a choice.
  final String Function(T value) labelOf;

  /// Called with the new choice.
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final style = context.textTheme.labelLarge?.copyWith(
      color: context.colorScheme.onSurface,
    );
    return GlassSegmentedControl(
      // The segments are 4 less, and still large enough to hit.
      height: 52,
      quality: GlassQuality.standard,
      segments: [
        for (final value in values) GlassSegment(label: labelOf(value)),
      ],
      selectedIndex: values.indexOf(selected),
      selectedTextStyle: style?.copyWith(fontWeight: FontWeight.w700),
      unselectedTextStyle: style,
      onSegmentSelected: (index) => onChanged(values[index]),
    );
  }
}
