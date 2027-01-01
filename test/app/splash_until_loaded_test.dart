import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_world_map/app/splash_until_loaded.dart';
import 'package:visa_world_map/features/favorites/domain/entities/favorites.dart';
import 'package:visa_world_map/features/favorites/presentation/bloc/favorites_bloc.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/domain/failures/visa_map_failure.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';

import '../helpers/map_app.dart';
import '../helpers/visa_data.dart';

class _Settings extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

class _Map extends MockBloc<VisaMapEvent, VisaMapState> implements VisaMapBloc;

class _Documents extends MockBloc<TravelDocumentsEvent, TravelDocumentsState>
    implements TravelDocumentsBloc;

class _Favorites extends MockBloc<FavoritesEvent, FavoritesState>
    implements FavoritesBloc;

Future<void> main() async {
  final data = await shippedData();
  const settings = SettingsState.ready(AppSettings.defaults);
  const favorites = FavoritesState.ready(Favorites.none);

  for (final (name, map, documents) in [
    (
      'loaded',
      VisaMapState.ready(readyMap(data, const [])),
      const TravelDocumentsState.ready(IListConst([])),
    ),
    (
      'loaded or failed',
      const VisaMapState.failed(
        VisaMapFailure.unreadableAsset('a'),
        documents: IListConst([]),
      ),
      const TravelDocumentsState.unavailable(TravelDocumentsFailure.storage()),
    ),
  ]) {
    testWidgets('stays until everything has $name', (tester) async {
      final settingsStates = StreamController<SettingsState>();
      final mapStates = StreamController<VisaMapState>();
      final documentsStates = StreamController<TravelDocumentsState>();
      final favoritesStates = StreamController<FavoritesState>();
      addTearDown(settingsStates.close);
      addTearDown(mapStates.close);
      addTearDown(documentsStates.close);
      addTearDown(favoritesStates.close);
      final settingsBloc = _Settings();
      final mapBloc = _Map();
      final documentsBloc = _Documents();
      final favoritesBloc = _Favorites();
      whenListen(
        settingsBloc,
        settingsStates.stream,
        initialState: const SettingsState.initial(),
      );
      whenListen(
        mapBloc,
        mapStates.stream,
        initialState: const VisaMapState.loading(),
      );
      whenListen(
        documentsBloc,
        documentsStates.stream,
        initialState: const TravelDocumentsState.initial(),
      );
      whenListen(
        favoritesBloc,
        favoritesStates.stream,
        initialState: const FavoritesState.initial(),
      );

      tester.binding.resetFirstFrameSent();
      FlutterNativeSplash.preserve(widgetsBinding: tester.binding);
      addTearDown(FlutterNativeSplash.remove);
      await tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<SettingsBloc>.value(value: settingsBloc),
            BlocProvider<VisaMapBloc>.value(value: mapBloc),
            BlocProvider<TravelDocumentsBloc>.value(value: documentsBloc),
            BlocProvider<FavoritesBloc>.value(value: favoritesBloc),
          ],
          child: const SplashUntilLoaded(child: SizedBox.shrink()),
        ),
      );
      for (final load in [
        () => settingsStates.add(settings),
        () => documentsStates.add(documents),
        () => favoritesStates.add(favorites),
        () => mapStates.add(map),
      ]) {
        expect(tester.binding.sendFramesToEngine, isFalse);
        load();
        await tester.pump();
      }
      expect(tester.binding.sendFramesToEngine, isTrue);
    });
  }
}
