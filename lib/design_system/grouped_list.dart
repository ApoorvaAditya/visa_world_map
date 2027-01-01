import 'dart:math' show max;

import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_switch.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// A drawer with [GroupedSection]s, like the ones of Apple's settings.
class GroupedPage extends StatelessWidget {
  /// Creates the page.
  const new({required this.title, required this.children, super.key});

  /// Name of the page.
  final String title;

  /// Sections and what stands between them.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => FitsDrawer(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DrawerTitleBar(title: title),
        Flexible(
          child: ListView(
            shrinkWrap: true,
            padding: EdgeInsets.fromLTRB(
              context.spacing.md,
              context.spacing.sm,
              context.spacing.md,
              // Room for the keyboard, so that the last rows can be scrolled
              // above it.
              max(context.spacing.md, MediaQuery.paddingOf(context).bottom) +
                  MediaQuery.viewInsetsOf(context).bottom,
            ),
            children: children,
          ),
        ),
      ],
    ),
  );
}

/// Rows that belong together, on one rounded card.
class GroupedSection extends StatelessWidget {
  /// Creates the section.
  const new({
    required this.children,
    this.header,
    this.footer,
    this.error,
    super.key,
  });

  /// Name of the section, above the card.
  final String? header;

  /// Explanation below the card.
  final String? footer;

  /// What is wrong with what the rows say. Shown below the card.
  final String? error;

  /// The rows.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final inset = EdgeInsets.symmetric(horizontal: context.spacing.md);
    final color = context.colorScheme.onSurfaceVariant;
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: [
          if (header case final String header)
            Padding(
              padding: inset,
              child: Semantics(
                header: true,
                child: Text(
                  header,
                  style: context.textTheme.titleSmall?.copyWith(color: color),
                ),
              ),
            ),
          Material(
            color: context.colorScheme.surfaceContainerHigh,
            shape: RoundedSuperellipseBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(context.radii.card),
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (index, child) in children.indexed) ...[
                  if (index > 0) const GroupedDivider(),
                  child,
                ],
              ],
            ),
          ),
          if (error case final String error)
            Padding(
              padding: inset,
              child: Semantics(
                liveRegion: true,
                child: Text(
                  error,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.error,
                  ),
                ),
              ),
            ),
          if (footer case final String footer)
            Padding(
              padding: inset,
              child: Text(
                footer,
                style: context.textTheme.bodySmall?.copyWith(color: color),
              ),
            ),
        ],
      ),
    );
  }
}

/// The line between two rows of a [GroupedSection]. The section draws it; only
/// a row that comes and goes brings its own.
class GroupedDivider extends StatelessWidget {
  /// Creates the line.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Divider(
    height: context.strokes.hairline,
    thickness: context.strokes.hairline,
    indent: context.spacing.md,
    endIndent: context.spacing.md,
  );
}

/// One row of a [GroupedSection].
class GroupedRow extends StatelessWidget {
  /// Creates a row.
  const new({
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.isEnabled = true,
    super.key,
  }) : _isChosen = null,
       _isExclusive = false,
       _isOn = null,
       _onChanged = null;

  /// Creates a row that is one of several to choose from. A tick marks the
  /// one that is on.
  const new choice({
    required this.title,
    required bool this._isChosen,
    required this.onTap,
    this.subtitle,
    super.key,
  }) : leading = null,
       trailing = null,
       isEnabled = true,
       _isExclusive = true,
       _isOn = null,
       _onChanged = null;

  /// Creates a row that is in or out, whatever the others are. A tick marks
  /// one that is in.
  const new check({
    required this.title,
    required bool isChecked,
    required this.onTap,
    this.subtitle,
    super.key,
  }) : leading = null,
       trailing = null,
       isEnabled = true,
       _isChosen = isChecked,
       _isExclusive = false,
       _isOn = null,
       _onChanged = null;

  /// Creates a row with a switch at its end. A tap anywhere switches it.
  const new toggle({
    required this.title,
    required bool this._isOn,
    required ValueChanged<bool> this._onChanged,
    this.subtitle,
    this.leading,
    super.key,
  }) : trailing = null,
       onTap = null,
       isEnabled = true,
       _isChosen = null,
       _isExclusive = false;

  /// What the row is about.
  final Widget title;

  /// More about it, below.
  final Widget? subtitle;

  /// In front of the text.
  final Widget? leading;

  /// At the end of the row.
  final Widget? trailing;

  /// Called on tap.
  final VoidCallback? onTap;

  /// Whether what it does is possible right now. A row that is not stays,
  /// greyed out.
  final bool isEnabled;

  final bool? _isChosen;
  final bool _isExclusive;
  final bool? _isOn;
  final ValueChanged<bool>? _onChanged;

  @override
  Widget build(BuildContext context) {
    final isChosen = _isChosen;
    final isOn = _isOn;
    final onChanged = _onChanged;
    final tap = !isEnabled
        ? null
        : isOn == null || onChanged == null
        ? onTap
        : () => onChanged(!isOn);
    final disabled = isEnabled ? null : Theme.of(context).disabledColor;
    return MergeSemantics(
      child: Semantics(
        button: isChosen == null && isOn == null && onTap != null ? true : null,
        enabled: isEnabled ? null : false,
        toggled: isOn,
        inMutuallyExclusiveGroup: _isExclusive ? true : null,
        checked: isChosen,
        child: InkWell(
          onTap: tap,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: context.sizes.row),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
              child: Row(
                spacing: context.spacing.smPlus,
                children: [
                  if (leading case final Widget leading)
                    IconTheme.merge(
                      data: IconThemeData(color: disabled),
                      child: leading,
                    ),
                  Expanded(
                    // Only around the text: a switch would make the row higher
                    // than the others.
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: context.spacing.smPlus,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: context.spacing.xxs,
                        children: [
                          DefaultTextStyle.merge(
                            style: context.textTheme.bodyLarge?.copyWith(
                              color: disabled,
                            ),
                            child: title,
                          ),
                          if (subtitle case final Widget subtitle)
                            DefaultTextStyle.merge(
                              style: context.textTheme.bodySmall?.copyWith(
                                color:
                                    disabled ??
                                    context.colorScheme.onSurfaceVariant,
                              ),
                              child: subtitle,
                            ),
                        ],
                      ),
                    ),
                  ),
                  if (isChosen != null)
                    Opacity(
                      opacity: isChosen ? 1 : 0,
                      child: Icon(
                        AppIcons.check.of(context),
                        size: context.sizes.iconLg,
                      ),
                    ),
                  // Only shows it: the row is what is tapped, and what
                  // says whether it is on.
                  if (isOn != null)
                    ExcludeSemantics(
                      child: ExcludeFocus(
                        child: IgnorePointer(
                          child: AdaptiveSwitch(value: isOn, onChanged: (_) {}),
                        ),
                      ),
                    ),
                  if (trailing case final Widget trailing)
                    IconTheme.merge(
                      data: IconThemeData(
                        size: context.sizes.iconMd,
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                      child: trailing,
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
