import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/app/app_router.dart';
import 'package:visa_world_map/app/not_found_page.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:visa_world_map/features/settings/presentation/pages/settings_page.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/map_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/infrastructure/session/no_session_status.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/app_theme.dart';

import '../helpers/map_app.dart';
import '../helpers/visa_data.dart';

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

void main() {
  late _MockSettingsBloc settingsBloc;
  late VisaMapData data;

  setUpAll(() async => data = await shippedData());

  setUp(() {
    settingsBloc = _MockSettingsBloc();
    when(() => settingsBloc.state)
        .thenReturn(const SettingsState.ready(AppSettings.defaults));
  });

  // The real app provides these above MaterialApp.
  Widget provide(Widget app) => withMapData(
    data,
    child: MultiBlocProvider(
      providers: [
        BlocProvider<SettingsBloc>.value(value: settingsBloc),
        BlocProvider<TravelDocumentsBloc>(
          create: (_) {
            final bloc = MockTravelDocumentsBloc();
            whenListen(
              bloc,
              const Stream<TravelDocumentsState>.empty(),
              initialState: const TravelDocumentsState.ready(IListConst([])),
            );
            return bloc;
          },
        ),
      ],
      child: GlassScope(child: app),
    ),
  );

  Future<void> pumpRouter(WidgetTester tester, {String? initialLocation}) {
    final router = createAppRouter(
      session: const NoSessionStatus(),
      policy: AuthRoutePolicy.open,
      initialLocation: initialLocation,
    );
    addTearDown(router.dispose);
    return tester.pumpWidget(
      provide(
        MaterialApp.router(
          theme: AppTheme.standard(),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
  }

  test('MapRoute resolves to the root path', () {
    expect(const MapRoute().location, '/');
  });

  testWidgets('starts on the map', (tester) async {
    await pumpRouter(tester);
    expect(find.byType(MapPage), findsOneWidget);
  });

  testWidgets('unknown locations show NotFoundPage and can go home', (
    tester,
  ) async {
    await pumpRouter(tester, initialLocation: '/does-not-exist');
    expect(find.byType(NotFoundPage), findsOneWidget);

    await tester.tap(find.text('Go to home'));
    // Not pumpAndSettle: the loading spinner animates forever.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(MapPage), findsOneWidget);
  });

  testWidgets('the settings button opens SettingsPage', (tester) async {
    await pumpRouter(tester);
    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(SettingsPage), findsOneWidget);
  });

  group('auth gate', () {
    final policy = AuthRoutePolicy.gated(
      signInLocation: '/settings',
      homeLocation: '/',
    ).getOrElse(() => fail('valid policy'));

    testWidgets('a signed-out user is sent to the sign-in location', (
      tester,
    ) async {
      when(() => settingsBloc.state)
          .thenReturn(const SettingsState.ready(AppSettings.defaults));
      final router = createAppRouter(
        session: const NoSessionStatus(),
        policy: policy,
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        provide(
          MaterialApp.router(
            theme: AppTheme.standard(),
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: router,
          ),
        ),
      );
      await tester.pump();
      expect(router.state.uri.path, '/settings');
      expect(find.byType(SettingsPage), findsOneWidget);
    });
  });
}
