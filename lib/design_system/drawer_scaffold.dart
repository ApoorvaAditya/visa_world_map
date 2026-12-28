import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/design_system/ui_style.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The bar at the top of a drawer: its name and a cross that closes it.
///
/// On Apple platforms the name is small and in the middle, as in Apple's own
/// sheets.
class DrawerTitleBar extends StatelessWidget {
  /// Creates the bar.
  const new({required this.title, super.key});

  /// Name of the page.
  final String title;

  @override
  Widget build(BuildContext context) {
    final text = Semantics(
      header: true,
      child: Text(
        title,
        textAlign: switch (UiStyle.of(context)) {
          UiStyle.apple || UiStyle.appleDrawn => TextAlign.center,
          UiStyle.material => TextAlign.start,
        },
        style: switch (UiStyle.of(context)) {
          UiStyle.apple || UiStyle.appleDrawn => context.textTheme.titleMedium,
          UiStyle.material => context.textTheme.titleLarge,
        },
      ),
    );
    return DrawerBar(
      child: switch (UiStyle.of(context)) {
        UiStyle.apple || UiStyle.appleDrawn => Padding(
          // As wide as the cross, so that the name is in the middle.
          padding: EdgeInsetsDirectional.only(
            start: DrawerCloseButton.size + context.spacing.sm,
          ),
          child: text,
        ),
        UiStyle.material => text,
      },
    );
  }
}

/// The top of a drawer: [child] with a cross next to it. Starts below the
/// handle of the drawer.
class DrawerBar extends StatelessWidget {
  /// Creates the top.
  const new({required this.child, this.action, super.key});

  /// What stands next to the cross.
  final Widget child;

  /// A button before the cross.
  final Widget? action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      context.spacing.md,
      20,
      context.spacing.md,
      context.spacing.sm,
    ),
    child: Row(
      spacing: context.spacing.sm,
      children: [
        Expanded(child: child),
        ?action,
        const DrawerCloseButton(),
      ],
    ),
  );
}

/// The name of a page about one thing, such as a country, with a picture of it.
/// Goes into a [DrawerBar].
class DrawerHeading extends StatelessWidget {
  /// Creates the name.
  const new(this.title, {this.picture, super.key});

  /// Name of the page.
  final String title;

  /// Stands before the name.
  final Widget? picture;

  @override
  Widget build(BuildContext context) => Padding(
    // In line with the text below, not with the edge of the cards.
    padding: EdgeInsetsDirectional.only(start: context.spacing.sm),
    child: Row(
      spacing: 12,
      children: [
        ?picture,
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.headlineSmall,
            ),
          ),
        ),
      ],
    ),
  );
}

/// The thin bright edge of glass, for round controls that lie on a drawer. Real
/// glass has nothing to show there: the drawer is opaque.
BorderSide glassEdge(BuildContext context) => switch (UiStyle.of(context)) {
  UiStyle.apple || UiStyle.appleDrawn => BorderSide(
    color: context.colorScheme.onSurface.withValues(alpha: 0.14),
    width: 0.5,
  ),
  UiStyle.material => BorderSide.none,
};

/// The cross that closes the drawer it lies on.
class DrawerCloseButton extends StatelessWidget {
  /// Creates the button.
  const new({super.key});

  /// Width and height of what can be touched.
  static const double size = 44;

  @override
  Widget build(BuildContext context) => DrawerIconButton(
    icon: AppIcons.close,
    label: context.l10n.closeButtonLabel,
    onPressed: () => context.pop(),
  );
}

/// A round button on a drawer: glass on Apple platforms, a Material button
/// elsewhere.
class DrawerIconButton extends StatelessWidget {
  /// Creates the button.
  const new({
    required this.icon,
    required this.label,
    required this.onPressed,
    super.key,
  });

  /// What it shows.
  final AppIcon icon;

  /// Name for screen readers and the tooltip.
  final String label;

  /// Called on tap.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => switch (UiStyle.of(context)) {
    UiStyle.apple || UiStyle.appleDrawn => SizedBox.square(
      dimension: DrawerCloseButton.size,
      child: GlassIconButton(
        icon: icon,
        label: label,
        onPressed: onPressed,
        size: DrawerCloseButton.size,
      ),
    ),
    UiStyle.material => IconButton(
      tooltip: label,
      constraints: const BoxConstraints.tightFor(
        width: DrawerCloseButton.size,
        height: DrawerCloseButton.size,
      ),
      style: IconButton.styleFrom(
        backgroundColor: context.colorScheme.surfaceContainerHigh,
        foregroundColor: context.colorScheme.onSurface,
        padding: EdgeInsets.zero,
      ),
      icon: Icon(icon.of(context), size: 20),
      onPressed: onPressed,
    ),
  };
}
