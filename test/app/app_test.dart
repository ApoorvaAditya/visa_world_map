import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:app_url/app_url.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/app/app.dart';
import 'package:visa_world_map/app/haptics_gate.dart';
import 'package:visa_world_map/di/injection.dart';
import 'package:visa_world_map/features/favorites/presentation/bloc/favorites_bloc.dart';
import 'package:visa_world_map/features/friends/data/repositories/share_codes_impl.dart';
import 'package:visa_world_map/features/friends/domain/entities/friends.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_pasteboard.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_share_codes.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_text_sharer.dart';
import 'package:visa_world_map/features/friends/presentation/bloc/friends_bloc.dart';
import 'package:visa_world_map/features/friends/presentation/pages/compare_page.dart';
import 'package:visa_world_map/features/friends/presentation/pages/friend_form_page.dart';
import 'package:visa_world_map/features/reminders/application/schedule_reminders.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/app_language.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/haptics_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/locale_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/map_palette.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/reminders_preference.dart';
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_demo_travel_documents_repository.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/application/load_visa_map.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/access_bar.dart';
import 'package:visa_world_map/infrastructure/session/no_session_status.dart';
import 'package:visa_world_map/theme/map_colors.dart';

import '../features/settings/helpers.dart';
import '../helpers/fixtures.dart';
import '../helpers/map_app.dart';
import '../helpers/visa_data.dart';

class _MockSchedule extends Mock implements ScheduleReminders;

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

final class _Session implements SessionStatus {
  final controller = StreamController<SessionState>.broadcast();

  @override
  SessionState state = SessionState.signedIn(
    SessionUserId.create('a').getOrElse((f) => fail('$f')),
  );

  @override
  Stream<SessionState> get changes => controller.stream;

  void emit(SessionState next) {
    state = next;
    controller.add(next);
  }
}

void main() {
  late _MockSettingsBloc settingsBloc;
  late _Session session;
  late VisaMapData data;

  setUpAll(() async => data = await shippedData());

  setUp(() {
    session = _Session();
    addTearDown(session.controller.close);
    settingsBloc = _MockSettingsBloc();
    getIt
      ..registerFactory<SettingsBloc>(() => settingsBloc)
      ..registerFactory<TravelDocumentsBloc>(() {
        final bloc = MockTravelDocumentsBloc();
        whenListen(
          bloc,
          Stream.value(TravelDocumentsState.ready([passportOf('IND')].lock)),
          initialState: const TravelDocumentsState.initial(),
        );
        return bloc;
      })
      ..registerFactory<FavoritesBloc>(noFavorites)
      ..registerFactory<VisaMapBloc>(
        () => VisaMapBloc(
          LoadVisaMap(FixedVisaMapRepository(right(data))),
          FakeClock(DateTime(2027, 1, 2)),
        ),
      )
      ..registerFactory<FriendsBloc>(
        () => friendsBlocOn(MemoryFriendsRepository(Friends.none)),
      )
      ..registerSingleton<IShareCodes>(ShareCodesImpl(SequentialIdGenerator()))
      ..registerSingleton<ITextSharer>(RecordingSharer())
      ..registerSingleton<IPasteboard>(FakePasteboard())
      ..registerSingleton<UrlService>(MockUrlService())
      ..registerSingleton<SessionStatus>(const NoSessionStatus())
      ..registerSingleton<AuthRoutePolicy>(AuthRoutePolicy.open);
  });

  tearDown(getIt.reset);

  testWidgets('renders nothing until settings are loaded', (tester) async {
    when(() => settingsBloc.state).thenReturn(const SettingsState.initial());
    await tester.pumpWidget(const App());
    expect(find.byType(MaterialApp), findsNothing);
    verify(() => settingsBloc.add(const SettingsEvent.started())).called(1);
  });

  testWidgets('screens and blocs start fresh when the signed-in user changes', (
    tester,
  ) async {
    await getIt.unregister<SessionStatus>();
    getIt.registerSingleton<SessionStatus>(session);
    when(() => settingsBloc.state)
        .thenReturn(const SettingsState.ready(AppSettings.defaults));
    await tester.pumpWidget(const App());
    await tester.pump();
    RouterConfig<Object>? router() =>
        tester.widget<MaterialApp>(find.byType(MaterialApp)).routerConfig;
    final before = router();

    session.emit(const SessionState.signedOut());
    await tester.pump();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();

    expect(router(), isNot(same(before)));
  });

  testWidgets('documents that cannot be read leave none on the map', (
    tester,
  ) async {
    // As when a demo ends and the saved documents cannot be read.
    final states = StreamController<TravelDocumentsState>();
    addTearDown(states.close);
    final documents = MockTravelDocumentsBloc();
    whenListen(
      documents,
      states.stream,
      initialState: const TravelDocumentsState.initial(),
    );
    final map = VisaMapBloc(
      LoadVisaMap(FixedVisaMapRepository(right(data))),
      FakeClock(DateTime(2027, 1, 2)),
    );
    await getIt.unregister<TravelDocumentsBloc>();
    await getIt.unregister<VisaMapBloc>();
    getIt
      ..registerFactory<TravelDocumentsBloc>(() => documents)
      ..registerFactory<VisaMapBloc>(() => map);
    when(() => settingsBloc.state)
        .thenReturn(const SettingsState.ready(AppSettings.defaults));
    await tester.pumpWidget(const App());
    await tester.pump();
    List<TravelDocument> shown() => switch (map.state) {
      VisaMapReady(:final view) => view.documents.toList(),
      VisaMapLoading() || VisaMapFailed() => fail('${map.state}'),
    };

    states.add(
      TravelDocumentsState.ready(
        [passportOf('IND')].lock,
        mode: DocumentsMode.demo,
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(shown(), [passportOf('IND')]);

    states.add(
      const TravelDocumentsState.unavailable(TravelDocumentsFailure.storage()),
    );
    await tester.pump();
    await tester.pump();
    expect(shown(), isEmpty);
  });

  testWidgets('schedules reminders while they are on', (tester) async {
    final schedule = _MockSchedule();
    when(() => schedule(any())).thenAnswer((_) async => right(unit));
    getIt.registerFactory<ScheduleReminders>(() => schedule);
    when(() => settingsBloc.state).thenReturn(
      SettingsState.ready(
        AppSettings.defaults.copyWith(reminders: RemindersPreference.on),
      ),
    );
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();
    verify(() => schedule(any(that: isNotEmpty))).called(1);
  });

  testWidgets('applies the saved language and colours', (tester) async {
    when(() => settingsBloc.state).thenReturn(
      SettingsState.ready(
        AppSettings.defaults.copyWith(
          locale: languageOf('es'),
          palette: MapPalette.colorBlind,
        ),
      ),
    );
    await tester.pumpWidget(const App());
    await tester.pump();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.locale, const Locale('es'));
    expect(app.theme?.extension<MapColors>(), MapColors.colorBlind);
    // The stored passport reached the map, and everything is in Spanish.
    await tester.pumpAndSettle();
    expect(tabNamed('Países'), findsOneWidget);
    expect(find.byType(AccessBar), findsOneWidget);
  });

  testWidgets('vibrates only if the user wants it', (tester) async {
    addTearDown(() => HapticsGate.isOpen = false);
    final states = StreamController<SettingsState>();
    addTearDown(states.close);
    whenListen(
      settingsBloc,
      states.stream,
      initialState: const SettingsState.ready(AppSettings.defaults),
    );
    await tester.pumpWidget(const App());
    await tester.pump();
    for (final (haptics, isOpen) in [
      (HapticsPreference.system, true),
      (HapticsPreference.off, false),
    ]) {
      states.add(
        SettingsState.ready(AppSettings.defaults.copyWith(haptics: haptics)),
      );
      await tester.pumpAndSettle();
      expect(HapticsGate.isOpen, isOpen);
    }
  });

  testWidgets("names places on Apple's globe in the language of the app", (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final told = <Object?>[];
    const channel = MethodChannel('world_globe/labels');
    final messenger = tester.binding.defaultBinaryMessenger
      ..setMockMethodCallHandler(channel, (call) async {
        told.add(call.arguments);
        return null;
      });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final states = StreamController<SettingsState>();
    addTearDown(states.close);
    whenListen(
      settingsBloc,
      states.stream,
      initialState: const SettingsState.initial(),
    );
    // Not a constant, so that the constructor runs too.
    await tester.pumpWidget(App(key: UniqueKey()));
    const spanish = LocalePreference.language(AppLanguage.spanish);
    for (final settings in [
      AppSettings.defaults.copyWith(locale: spanish),
      // Only another language tells it again.
      AppSettings.defaults.copyWith(
        locale: spanish,
        palette: MapPalette.colorBlind,
      ),
      AppSettings.defaults,
    ]) {
      states.add(SettingsState.ready(settings));
      await tester.pump();
    }
    expect(told, ['es', null]);
    // Apple's controls start timers of their own.
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('provides what the friends pages need', (tester) async {
    when(() => settingsBloc.state)
        .thenReturn(const SettingsState.ready(AppSettings.defaults));
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();
    final router = tester.widget<MaterialApp>(find.byType(MaterialApp));
    final config = router.routerConfig;
    if (config is! GoRouter) fail('$config');
    config.go('/friends/new');
    await tester.pumpAndSettle();
    expect(find.byType(FriendFormPage), findsOneWidget);
    config.go('/friends/compare?with=00000000-0000-4000-8000-000000000001');
    await tester.pumpAndSettle();
    expect(find.byType(ComparePage), findsOneWidget);
  });
}
