import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Says what the map shows when that is not today.
class MapBanner extends StatelessWidget {
  /// Creates the banner.
  const new(this.text, {super.key});

  /// What it shows.
  final String text;

  @override
  Widget build(BuildContext context) => Align(
    alignment: AlignmentDirectional.centerStart,
    child: Semantics(
      liveRegion: true,
      container: true,
      child: SolidPanel(
        radius: 22,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: Text(
              text,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.titleSmall,
            ),
          ),
        ),
      ),
    ),
  );
}
