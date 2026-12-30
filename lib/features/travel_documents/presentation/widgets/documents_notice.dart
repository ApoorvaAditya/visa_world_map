import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Says so when the saved documents could not be read. Without it the app
/// would look as if there were none.
class DocumentsNotice extends StatelessWidget {
  /// Creates the notice.
  const new({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<TravelDocumentsBloc, TravelDocumentsState>(
        builder: (context, state) => switch (state) {
          TravelDocumentsInitial() ||
          TravelDocumentsReady() => const SizedBox.shrink(),
          TravelDocumentsUnavailable(:final failure) => Semantics(
            liveRegion: true,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                context.spacing.lg,
                0,
                context.spacing.lg,
                context.spacing.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: switch (failure) {
                  TravelDocumentsStorageFailure() => [
                    Text(context.l10n.documentsErrorRead),
                    TextButton(
                      onPressed: () => context.read<TravelDocumentsBloc>().add(
                        const TravelDocumentsEvent.started(),
                      ),
                      child: Text(context.l10n.retryButtonLabel),
                    ),
                  ],
                  TravelDocumentsCorruptedDataFailure() => [
                    Text(context.l10n.documentsErrorCorrupted),
                  ],
                },
              ),
            ),
          ),
        },
      );
}
