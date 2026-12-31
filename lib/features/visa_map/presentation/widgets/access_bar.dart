import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_filter.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The world in one bar, divided by how you get in, easiest first. The
/// [StatusFilter] over the globe is its legend. Its parts slide to their new
/// lengths when the counts change.
class AccessBar extends StatelessWidget {
  /// Creates the bar.
  const new({required this.view, this.access, super.key});

  /// Added to every count, so that even one place stays visible.
  static const int _least = 3;

  /// What the globe shows.
  final MapView view;

  /// The places to count in place of those of today, such as those of another
  /// day.
  final IMap<PlaceCode, PlaceAccess>? access;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: ClipRRect(
      borderRadius: BorderRadius.circular(
        context.mapTokens.accessBarHeight / 2,
      ),
      child: SizedBox(
        height: context.mapTokens.accessBarHeight,
        child: TweenAnimationBuilder(
          tween: _WeightsTween(
            end: [
              for (final status in AccessStatus.shown)
                _weightOf(status).toDouble(),
            ].lock,
          ),
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : context.mapTokens.slide,
          curve: Curves.easeOutCubic,
          builder: (context, weights, _) => LayoutBuilder(
            builder: (context, constraints) =>
                Stack(children: _parts(context, weights, constraints.maxWidth)),
          ),
        ),
      ),
    ),
  );

  /// The parts next to each other over [width], as long as their [weights].
  List<Widget> _parts(
    BuildContext context,
    IList<double> weights,
    double width,
  ) {
    final gap = context.spacing.xxs;
    // The gap behind a part grows with it. The one behind the last part lies
    // past the end of the bar.
    double gapOf(double weight) => gap * (weight / _least).clamp(0, 1);
    final total = weights.fold<double>(0, (sum, weight) => sum + weight);
    final room = weights.fold(
      width + gap,
      (room, weight) => room - gapOf(weight),
    );
    final parts = <Widget>[];
    var start = 0.0;
    for (final (index, status) in AccessStatus.shown.indexed) {
      final weight = weights[index];
      if (weight == 0) continue;
      final length = room * weight / total;
      parts.add(
        PositionedDirectional(
          key: ValueKey(status),
          start: start,
          width: length,
          top: 0,
          bottom: 0,
          child: AnimatedOpacity(
            opacity: _isShown(status)
                ? 1
                : context.mapTokens.filteredOutOpacity,
            duration: context.mapTokens.fade,
            child: ColoredBox(
              color:
                  status.colorIn(context.mapColors) ??
                  context.colorScheme.onSurface.withValues(
                    alpha: context.mapTokens.emptyPartOpacity,
                  ),
            ),
          ),
        ),
      );
      start += length + gapOf(weight);
    }
    return parts;
  }

  /// How long the part of [status] is next to the others. 0 when it has none:
  /// one without places is only there when the filter asks for it.
  int _weightOf(AccessStatus status) => switch (_countOf(status)) {
    0 when !view.filter.contains(status) => 0,
    final count => count + _least,
  };

  int _countOf(AccessStatus status) => switch (access) {
    null => view.countOf(status),
    final access =>
      access.values.where((answer) => answer.status.group == status).length,
  };

  bool _isShown(AccessStatus status) =>
      view.filter.isEmpty || view.filter.contains(status);
}

/// Moves every weight to its new value.
class _WeightsTween extends Tween<IList<double>> {
  new({required IList<double> super.end});

  @override
  IList<double> lerp(double t) {
    final to = end ?? const IListConst([]);
    final from = begin ?? to;
    return [
      for (final (index, weight) in to.indexed)
        from[index] + (weight - from[index]) * t,
    ].lock;
  }
}
