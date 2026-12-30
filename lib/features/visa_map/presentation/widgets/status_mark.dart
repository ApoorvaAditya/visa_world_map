import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The colour of a status on the globe, as a dot. A ring for what stays dark
/// there.
class StatusDot extends StatelessWidget {
  /// Creates the dot of [status].
  const new(this.status, {super.key});

  /// Whose colour.
  final AccessStatus status;

  @override
  Widget build(BuildContext context) {
    final color = status.colorIn(context.mapColors);
    return DecoratedBox(
      decoration: ShapeDecoration(
        shape: CircleBorder(
          side: color == null
              ? BorderSide(
                  color: context.colorScheme.outline,
                  width: context.mapTokens.boldStroke,
                )
              : BorderSide.none,
        ),
        color: color,
      ),
      child: SizedBox.square(dimension: context.mapTokens.statusDot),
    );
  }
}

/// A status in words, with its colour next to it.
class StatusLabel extends StatelessWidget {
  /// Creates the label of [status].
  const new(this.status, {this.text, this.style, super.key});

  /// The status.
  final AccessStatus status;

  /// More exact words than the name of the status.
  final String? text;

  /// Style of the words.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Row(
    spacing: context.spacing.sm,
    children: [
      StatusDot(status),
      Expanded(
        child: Text(
          text ?? status.label(context.l10n),
          style:
              style ??
              context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
        ),
      ),
    ],
  );
}

/// What one answer turns into, with an arrow in between. When the status
/// stays the same, the words are about the stay.
class StatusChange extends StatelessWidget {
  /// Creates the change.
  const new({required this.before, required this.after, super.key});

  /// The answer until now.
  final PlaceAccess before;

  /// The answer from then on.
  final PlaceAccess after;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // Nothing was known before your first passport.
    if (before.status == AccessStatus.notSet) return StatusLabel(after.status);
    final sameStatus = before.status == after.status;
    String words(PlaceAccess access) => sameStatus
        ? access.stayLabel(l10n) ?? access.status.label(l10n)
        : access.status.label(l10n);
    final style = context.textTheme.bodyMedium?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return Semantics(
      label: l10n.timelineChange(words(before), words(after)),
      excludeSemantics: true,
      child: Wrap(
        spacing: context.mapTokens.tightGap,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          StatusDot(before.status),
          Text(words(before), style: style),
          Icon(
            AppIcons.becomes.of(context),
            size: context.mapTokens.inlineIcon,
            color: context.colorScheme.onSurfaceVariant,
          ),
          if (!sameStatus) StatusDot(after.status),
          Text(words(after), style: style),
        ],
      ),
    );
  }
}
