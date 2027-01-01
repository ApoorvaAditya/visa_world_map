import 'dart:math' show max;

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/fading_text.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/flap_number.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// How many places there are to enter without an embassy visit, or in the
/// filter, like a departures board with a caption next to it.
class PlacesHeadline extends StatelessWidget {
  /// Creates the headline.
  const new({
    required this.count,
    required this.total,
    required this.isFiltered,
    this.isHeader = false,
    super.key,
  });

  /// The number itself.
  final int count;

  /// How many places [count] is a part of.
  final int total;

  /// Whether [count] is what a filter lets through.
  final bool isFiltered;

  /// Whether it names the page it is on.
  final bool isHeader;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final share = switch (count) {
      0 => 0.0,
      _ when count == total => 1.0,
      // Few are not none, and most are not all, as rounding would say.
      _ => (count / total).clamp(0.01, 0.99),
    };
    return Semantics(
      header: isHeader,
      label: isFiltered
          ? l10n.headlineFiltered(count, total, share)
          : l10n.headlineReachable(count, total, share),
      excludeSemantics: true,
      child: Flex(
        direction: context.hasLargeText ? Axis.vertical : Axis.horizontal,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: context.hasLargeText
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        spacing: context.hasLargeText ? 0 : context.spacing.md,
        children: [
          FlapNumber(
            // Always three tiles, so that the words next to it stay in place.
            NumberFormat('000', l10n.localeName).format(count),
            padding: max(0, 3 - '$count'.length),
            style: context.textTheme.displaySmall,
          ),
          Flexible(
            // Each on a line of its own, so that neither ever breaks
            // elsewhere.
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FadingText(
                  l10n.headlineTotal(total, share),
                  style: context.textTheme.titleMedium,
                ),
                FadingText(
                  isFiltered
                      ? l10n.headlineFilteredCaption
                      : l10n.headlineReachableCaption,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
