import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:visa_world_map/features/favorites/presentation/bloc/favorites_bloc.dart';
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';

/// Takes the native splash away (see `bootstrap`) once all that the first page
/// shows is there: the settings, the map, the documents and the favorites. The
/// first visible frame has the user's language and no spinner.
///
/// What could not be loaded counts as loaded, because the page says so.
class SplashUntilLoaded extends StatelessWidget {
  /// Creates the widget above [child].
  const new({required this.child, super.key});

  /// The app.
  final Widget child;

  @override
  Widget build(BuildContext context) => MultiBlocListener(
    listeners: const [
      BlocListener<SettingsBloc, SettingsState>(listener: _uncover),
      BlocListener<VisaMapBloc, VisaMapState>(listener: _uncover),
      BlocListener<TravelDocumentsBloc, TravelDocumentsState>(
        listener: _uncover,
      ),
      BlocListener<FavoritesBloc, FavoritesState>(listener: _uncover),
    ],
    child: child,
  );

  static void _uncover(BuildContext context, Object? _) {
    final hasSettings = switch (context.read<SettingsBloc>().state) {
      SettingsInitial() => false,
      SettingsReady() => true,
    };
    final hasMap = switch (context.read<VisaMapBloc>().state) {
      VisaMapLoading() => false,
      VisaMapFailed() || VisaMapReady() => true,
    };
    final hasDocuments = switch (context.read<TravelDocumentsBloc>().state) {
      TravelDocumentsInitial() => false,
      TravelDocumentsUnavailable() || TravelDocumentsReady() => true,
    };
    final hasFavorites = switch (context.read<FavoritesBloc>().state) {
      FavoritesInitial() => false,
      FavoritesReady() => true,
    };
    // Does nothing the second time.
    if (hasSettings && hasMap && hasDocuments && hasFavorites) {
      FlutterNativeSplash.remove();
    }
  }
}
