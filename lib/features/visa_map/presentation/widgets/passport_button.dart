import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// For when no passport counts: opens the form for the first one, or the last
/// one that expired.
///
/// Not an `AdaptiveButton`: a native view cannot lie on a drawer without a
/// visible edge.
class PassportButton extends StatelessWidget {
  /// Creates the button.
  const new({required this.view, super.key});

  /// Knows which passports there are.
  final MapView view;

  @override
  Widget build(BuildContext context) => Center(
    child: view.endedPassport.match(
      () => FilledButton(
        onPressed: () =>
            const NewDocumentRoute(kind: DocumentKind.passport)
                .push<void>(context),
        child: Text(context.l10n.addPassportButton),
      ),
      (ended) => FilledButton(
        onPressed: () =>
            EditDocumentRoute(id: ended.passport.id.value).push<void>(context),
        child: Text(context.l10n.editDocument),
      ),
    ),
  );
}
