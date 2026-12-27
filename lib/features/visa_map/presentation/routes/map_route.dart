import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/map_page.dart';

part 'map_route.g.dart';

/// Typed route for the home screen: the world map.
@TypedGoRoute<MapRoute>(path: '/')
class MapRoute extends GoRouteData with $MapRoute {
  /// Creates the route.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => const MapPage();
}
