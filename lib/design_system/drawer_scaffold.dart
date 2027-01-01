import 'dart:math' show max;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/design_system/scroll_ink.dart';
import 'package:visa_world_map/design_system/ui_style.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The bar at the top of a drawer: its name, as large as the ones of the tabs,
/// and a cross that closes it.
class DrawerTitleBar extends StatelessWidget {
  /// Creates the bar.
  const new({required this.title, super.key});

  /// Name of the page.
  final String title;

  @override
  Widget build(BuildContext context) => DrawerBar(
    child: Padding(
      padding: EdgeInsetsDirectional.only(start: context.spacing.sm),
      child: Semantics(
        header: true,
        child: Text(title, style: context.textTheme.headlineMedium),
      ),
    ),
  );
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
      context.sizes.sheetGrip,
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

/// A page whose [bar] stays while its [slivers] scroll below it. The drawer
/// comes up no higher than they need.
class DrawerList extends StatelessWidget {
  /// Creates the page.
  const new({required this.bar, required this.slivers, super.key});

  /// The top of the page, with the cross: a [DrawerBar] or [DrawerTitleBar].
  final Widget bar;

  /// What the page holds.
  final List<Widget> slivers;

  @override
  Widget build(BuildContext context) => FitsDrawer(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        bar,
        Flexible(
          child: ScrollInk(
            child: CustomScrollView(
              shrinkWrap: true,
              slivers: [
                ...slivers,
                SliverPadding(
                  padding: EdgeInsets.only(
                    bottom: max(
                      context.spacing.lg,
                      MediaQuery.paddingOf(context).bottom,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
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
      spacing: context.spacing.smPlus,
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

/// The cross that closes the drawer it lies on.
class DrawerCloseButton extends StatelessWidget {
  /// Creates the button.
  const new({super.key});

  @override
  Widget build(BuildContext context) => DrawerIconButton(
    icon: AppIcons.close,
    label: context.l10n.closeButtonLabel,
    onPressed: () => context.pop(),
  );
}

/// A round button on a drawer, in Apple's look on Apple platforms and a
/// Material button elsewhere.
///
/// Apple's own glass on iPhone and Mac, also on a page whose other controls are
/// drawn by Flutter. `Unclipped` keeps it from slowing the drawer down.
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
  Widget build(BuildContext context) {
    final size = context.mapTokens.compactControl;
    final style = UiStyle.ofButtons(context);
    return switch (style) {
      UiStyle.apple || UiStyle.appleDrawn => SizedBox.square(
        dimension: size,
        child: UiStyleOverride(
          style: style,
          child: GlassIconButton(
            icon: icon,
            label: label,
            onPressed: onPressed,
            size: size,
          ),
        ),
      ),
      UiStyle.material => IconButton(
        tooltip: label,
        constraints: BoxConstraints.tightFor(width: size, height: size),
        style: IconButton.styleFrom(
          backgroundColor: context.colorScheme.surfaceContainerHigh,
          foregroundColor: context.colorScheme.onSurface,
          padding: EdgeInsets.zero,
        ),
        icon: Icon(icon.of(context), size: context.sizes.iconMd),
        onPressed: onPressed,
      ),
    };
  }
}

/// Room at the end of a list on a drawer for the keyboard, so that the last
/// rows can be scrolled above it. A sliver.
///
/// Only this rebuilds while the keyboard slides in or out, not the list.
class KeyboardRoom extends StatelessWidget {
  /// Creates the room.
  const new({super.key});

  @override
  Widget build(BuildContext context) => SliverSafeArea(
    top: false,
    sliver: SliverToBoxAdapter(
      child: SizedBox(height: MediaQuery.viewInsetsOf(context).bottom),
    ),
  );
}
