import 'package:material_ui/material_ui.dart';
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
              ? BorderSide(color: context.colorScheme.outline, width: 2)
              : BorderSide.none,
        ),
        color: color,
      ),
      child: const SizedBox.square(dimension: 10),
    );
  }
}

/// A status in words, with its colour next to it.
class StatusLabel extends StatelessWidget {
  /// Creates the label of [status].
  const new(this.status, {this.before, this.text, this.style, super.key});

  /// The status.
  final AccessStatus status;

  /// More exact words than the name of the status.
  final String? text;

  /// Style of the words.
  final TextStyle? style;

  /// What it was until now, shown in front with an arrow.
  final AccessStatus? before;

  @override
  Widget build(BuildContext context) => Row(
    spacing: context.spacing.sm,
    children: [
      if (before case final before?) ...[
        StatusDot(before),
        Icon(
          Icons.arrow_forward,
          size: 14,
          color: context.colorScheme.onSurfaceVariant,
        ),
      ],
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
