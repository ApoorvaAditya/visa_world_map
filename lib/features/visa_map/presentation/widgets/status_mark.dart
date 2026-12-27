import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The map colour of a status, as a dot.
class StatusDot extends StatelessWidget {
  /// Creates the dot of [status].
  const new(this.status, {super.key});

  /// Whose colour.
  final AccessStatus status;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: ShapeDecoration(
      shape: CircleBorder(side: BorderSide(color: context.colorScheme.outline)),
      color: status.color(context.mapColors),
    ),
    child: const SizedBox.square(dimension: 12),
  );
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
