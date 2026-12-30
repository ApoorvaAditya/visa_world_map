import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_mark.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// A row of buttons, one for each way in, that floats over the globe above
/// the drawer. Each shows only its places, on the globe, in the list of
/// countries and on the timeline. Several can be on.
class StatusFilter extends StatelessWidget {
  /// Creates the row.
  const new({required this.view, super.key});

  /// What the globe shows.
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final parts = [
      for (final status in AccessStatus.shown)
        if (view.countOf(status) case final count
            when count > 0 || view.filter.contains(status))
          (status, count),
    ];
    return Semantics(
      container: true,
      label: l10n.filterLabel,
      child: SizedBox(
        height: context.sizes.control,
        // Not a lazy list: screen readers can reach every button.
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
          child: Row(
            children: [
              if (view.filter.isNotEmpty)
                Padding(
                  padding: EdgeInsetsDirectional.only(end: context.spacing.sm),
                  child: _Pill(
                    label: l10n.filterClear,
                    onTap: () => context.read<VisaMapBloc>().add(
                      const VisaMapEvent.filterCleared(),
                    ),
                    child: Icon(
                      AppIcons.close.of(context),
                      size: context.sizes.iconMd,
                    ),
                  ),
                ),
              for (final (status, count) in parts)
                Padding(
                  padding: EdgeInsetsDirectional.only(end: context.spacing.sm),
                  child: _Pill(
                    label: l10n.filterWithCount(status.label(l10n), count),
                    isSelected: view.filter.contains(status),
                    onTap: () => context.read<VisaMapBloc>().add(
                      VisaMapEvent.filterToggled(status),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: context.spacing.sm,
                      children: [
                        StatusDot(status),
                        Text(
                          l10n.number(count),
                          style: context.textTheme.titleSmall?.copyWith(
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                        Text(
                          status.label(l10n),
                          style: context.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A round button over the globe.
class _Pill extends StatelessWidget {
  const new({
    required this.label,
    required this.onTap,
    required this.child,
    this.isSelected,
  });

  /// What screen readers say.
  final String label;
  final VoidCallback onTap;
  final Widget child;

  /// Whether it is on; `null` for a button that is never on.
  final bool? isSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final button = OverGlobe(
      child: Material(
        color: scheme.surfaceContainerHigh,
        shape: StadiumBorder(
          side: isSelected ?? false
              ? BorderSide(
                  color: scheme.onSurface,
                  width: context.mapTokens.boldStroke,
                )
              : BorderSide(color: scheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: context.sizes.control,
              minHeight: context.sizes.control,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
              child: Center(widthFactor: 1, child: child),
            ),
          ),
        ),
      ),
    );
    return Semantics(
      label: label,
      button: true,
      selected: isSelected,
      onTap: onTap,
      excludeSemantics: true,
      child: isSelected == null
          ? Tooltip(message: label, excludeFromSemantics: true, child: button)
          : button,
    );
  }
}
