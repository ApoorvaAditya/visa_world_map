import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';

/// Builds a drawer's content from the map once it is ready, and nothing while
/// it is loading or failed: the map behind the drawer shows those states.
class MapReadyBuilder extends StatelessWidget {
  /// Creates the builder.
  const new({required this.builder, super.key});

  /// The content for the ready map's [MapView].
  final Widget Function(BuildContext context, MapView view) builder;

  @override
  Widget build(BuildContext context) => BlocBuilder<VisaMapBloc, VisaMapState>(
    builder: (context, state) => switch (state) {
      VisaMapLoading() || VisaMapFailed() => const SizedBox.shrink(),
      VisaMapReady(:final view) => builder(context, view),
    },
  );
}
