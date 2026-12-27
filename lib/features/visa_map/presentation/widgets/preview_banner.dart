import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Says that the map does not show today, and takes you back.
class PreviewBanner extends StatelessWidget {
  /// Creates the banner for [date].
  const new({required this.date, super.key});

  /// The day shown.
  final CalendarDate date;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    container: true,
    child: GlassPanel(
      radius: 24,
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: context.spacing.md,
          end: context.spacing.xs,
        ),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              context.l10n.previewBanner(date.label(context.l10n)),
              style: context.textTheme.titleSmall,
            ),
            TextButton(
              onPressed: () => context.read<VisaMapBloc>().add(
                const VisaMapEvent.previewed(None()),
              ),
              child: Text(context.l10n.backToToday),
            ),
          ],
        ),
      ),
    ),
  );
}
