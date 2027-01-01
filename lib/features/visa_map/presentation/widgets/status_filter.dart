import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/fading_text.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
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
  const new({required this.view, this.counted, super.key});

  /// What the globe shows.
  final MapView view;

  /// What the numbers count instead of today, while the timeline picks a day.
  final IMap<PlaceCode, PlaceAccess>? counted;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<VisaMapBloc>();
    return FilterRow(
      counts: [
        for (final status in AccessStatus.shown)
          if (view.countOf(status, on: counted) case final count
              // One that has places today stays while the days go by.
              when count > 0 ||
                  view.countOf(status) > 0 ||
                  view.filter.contains(status))
            (status, count),
      ],
      filter: view.filter,
      onToggled: (status) => bloc.add(VisaMapEvent.filterToggled(status)),
      onCleared: () => bloc.add(const VisaMapEvent.filterCleared()),
    );
  }
}

/// The row of buttons of a filter by way in, whatever it filters.
class FilterRow extends HookWidget {
  /// Creates the row.
  const new({
    required this.counts,
    required this.filter,
    required this.onToggled,
    required this.onCleared,
    super.key,
  });

  /// The ways in that have a button, and how many places each has.
  final List<(AccessStatus, int)> counts;

  /// The ones that are on. Empty shows everything.
  final ISet<AccessStatus> filter;

  /// Called with the way in whose button is tapped.
  final ValueChanged<AccessStatus> onToggled;

  /// Called when everything should show again.
  final VoidCallback onCleared;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // Whether there is more of the row past each edge.
    final more = useState((before: false, after: false));
    bool onMetrics(ScrollMetrics metrics) {
      final now = (
        before: metrics.extentBefore > 0,
        after: metrics.extentAfter > 0,
      );
      if (now != more.value) more.value = now;
      return false;
    }

    return Semantics(
      container: true,
      label: l10n.filterLabel,
      child: SizedBox(
        height: context.sizes.control,
        child: NotificationListener<ScrollMetricsNotification>(
          onNotification: (note) => onMetrics(note.metrics),
          child: NotificationListener<ScrollNotification>(
            onNotification: (note) => onMetrics(note.metrics),
            child: _EdgeFade(
              start: more.value.before,
              end: more.value.after,
              // Not a lazy list: screen readers can reach every button.
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
                child: Row(
                  children: [
                    _SlideIn(
                      child: filter.isEmpty
                          ? null
                          : Padding(
                              padding: EdgeInsetsDirectional.only(
                                end: context.spacing.sm,
                              ),
                              child: _Pill(
                                label: l10n.filterClear,
                                onTap: onCleared,
                                child: Icon(
                                  AppIcons.close.of(context),
                                  size: context.sizes.iconMd,
                                ),
                              ),
                            ),
                    ),
                    for (final (status, count) in counts)
                      Padding(
                        padding: EdgeInsetsDirectional.only(
                          end: context.spacing.sm,
                        ),
                        child: _Pill(
                          label: l10n.filterWithCount(
                            status.label(l10n),
                            count,
                          ),
                          isSelected: filter.contains(status),
                          onTap: () => onToggled(status),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: context.spacing.sm,
                            children: [
                              StatusDot(status),
                              FadingText(
                                l10n.number(count),
                                style: context.textTheme.titleSmall?.copyWith(
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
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
          ),
        ),
      ),
    );
  }
}

/// Slides its child in from the start, and back out, while what follows makes
/// room for it.
class _SlideIn extends StatelessWidget {
  const new({required this.child});

  /// `null` while there is nothing to show.
  final Widget? child;

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : context.mapTokens.slide,
    switchInCurve: Curves.easeOutCubic,
    switchOutCurve: Curves.easeInCubic,
    transitionBuilder: (child, animation) => SizeTransition(
      sizeFactor: animation,
      axis: Axis.horizontal,
      alignment: AlignmentDirectional.centerStart,
      child: SlideTransition(
        position: Tween(
          begin: Offset(
            // not-a-token: one width of the button, to the start side
            Directionality.of(context) == TextDirection.rtl ? 1 : -1,
            0,
          ),
          end: Offset.zero,
        ).animate(animation),
        child: FadeTransition(opacity: animation, child: child),
      ),
    ),
    child: child ?? const SizedBox.shrink(key: ValueKey(_SlideIn)),
  );
}

/// Fades [child] out at each edge that has more of it past it.
class _EdgeFade extends StatelessWidget {
  const new({required this.start, required this.end, required this.child});

  final bool start;
  final bool end;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!start && !end) return child;
    final width = context.mapTokens.edgeFade;
    // A mask: only how opaque each is counts.
    final shown = context.colorScheme.onSurface;
    // not-a-token: the see-through end of a mask, never seen
    final gone = shown.withValues(alpha: 0);
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) {
        // not-a-token: no wider than half the row, from each end
        final fade = bounds.width == 0
            ? 0.0
            : (width / bounds.width).clamp(0.0, 0.5);
        return LinearGradient(
          begin: AlignmentDirectional.centerStart.resolve(
            Directionality.of(context),
          ),
          end: AlignmentDirectional.centerEnd.resolve(
            Directionality.of(context),
          ),
          colors: [
            if (start) gone else shown,
            shown,
            shown,
            if (end) gone else shown,
          ],
          stops: [0, fade, 1 - fade, 1],
        ).createShader(bounds);
      },
      child: child,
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
