import 'package:app_core/testing.dart';
import 'package:app_url/app_url.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/favorites/application/get_favorites.dart';
import 'package:visa_world_map/features/favorites/application/toggle_favorite.dart';
import 'package:visa_world_map/features/favorites/domain/entities/favorites.dart';
import 'package:visa_world_map/features/favorites/domain/failures/favorites_failure.dart';
import 'package:visa_world_map/features/favorites/domain/repositories/i_favorites_repository.dart';
import 'package:visa_world_map/features/favorites/presentation/bloc/favorites_bloc.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/application/load_visa_map.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/failures/visa_map_failure.dart';
import 'package:visa_world_map/features/visa_map/domain/repositories/i_visa_map_repository.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/more_tab.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/app_theme.dart';

/// Records what screens ask of the stored documents.
class MockTravelDocumentsBloc
    extends MockBloc<TravelDocumentsEvent, TravelDocumentsState>
    implements TravelDocumentsBloc;

/// Shows a fixed state of the map.
class MockVisaMapBloc extends MockBloc<VisaMapEvent, VisaMapState>
    implements VisaMapBloc;

/// Shows the settings as they are at first.
class MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

/// Shows fixed favorites.
class MockFavoritesBloc extends MockBloc<FavoritesEvent, FavoritesState>
    implements FavoritesBloc;

/// A mock of the favorites that has none.
MockFavoritesBloc noFavorites() {
  final bloc = MockFavoritesBloc();
  whenListen(
    bloc,
    const Stream<FavoritesState>.empty(),
    initialState: const FavoritesState.ready(Favorites.none),
  );
  return bloc;
}

/// The favorites [codes].
Favorites favoritesOf(Iterable<String> codes) => Favorites(
  {
    for (final code in codes)
      PlaceCode.create(code).getOrElse((f) => fail('$f')),
  }.lock,
);

/// Keeps favorites in memory.
base class MemoryFavoritesRepository implements IFavoritesRepository {
  /// Creates the repository holding [favorites].
  new(this.favorites);

  /// What is stored.
  Favorites favorites;

  /// Set it to make every save fail.
  Option<FavoritesFailure> saveFailure = const None();

  @override
  Future<Either<FavoritesFailure, Favorites>> getFavorites() async =>
      right(favorites);

  @override
  Future<Either<FavoritesFailure, Unit>> saveFavorites(Favorites next) async {
    if (saveFailure case Some(value: final failure)) return left(failure);
    favorites = next;
    return right(unit);
  }
}

/// Records which links are opened.
class MockUrlService extends Mock implements UrlService;

/// Answers with a fixed result.
final class FixedVisaMapRepository implements IVisaMapRepository {
  /// Creates the repository.
  new(this.result);

  /// What [load] returns next.
  Either<VisaMapFailure, VisaMapData> result;

  @override
  Future<Either<VisaMapFailure, VisaMapData>> load() async => result;
}

/// The map's screens with real rules, real routes and the given documents.
class MapApp {
  /// Creates the app; see [pump].
  new(
    Either<VisaMapFailure, VisaMapData> data, {
    List<TravelDocument> documents = const [],
    DateTime? today,
    List<String> favorites = const [],
  }) : repository = FixedVisaMapRepository(data),
       favoritesStore = MemoryFavoritesRepository(favoritesOf(favorites)),
       clock = FakeClock(today ?? DateTime(2027, 1, 2, 12)) {
    this.favorites = FavoritesBloc(
      GetFavorites(favoritesStore),
      ToggleFavorite(favoritesStore),
    )..add(const FavoritesEvent.started());
    map = VisaMapBloc(LoadVisaMap(repository), clock)
      ..add(const VisaMapEvent.started())
      ..add(VisaMapEvent.documentsChanged(documents.lock));
    whenListen(
      this.documents,
      const Stream<TravelDocumentsState>.empty(),
      initialState: TravelDocumentsState.ready(documents.lock),
    );
    whenListen(
      settings,
      const Stream<SettingsState>.empty(),
      initialState: const SettingsState.ready(AppSettings.defaults),
    );
  }

  /// Lets the stored documents go through [states].
  void answerDocuments(
    Stream<TravelDocumentsState> states, {
    TravelDocumentsState initial = const TravelDocumentsState.ready(
      IListConst([]),
    ),
  }) => whenListen(documents, states, initialState: initial);

  /// Where the map data comes from.
  final FixedVisaMapRepository repository;

  /// Where the favorites are kept.
  final MemoryFavoritesRepository favoritesStore;

  /// The real bloc of the favorites.
  late final FavoritesBloc favorites;

  /// The time.
  final FakeClock clock;

  /// The real bloc behind the map.
  late final VisaMapBloc map;

  /// A mock of the stored documents.
  final documents = MockTravelDocumentsBloc();

  /// A mock of the settings.
  final settings = MockSettingsBloc();

  /// A mock of the browser.
  final links = MockUrlService();

  /// The router, once pumped.
  late final GoRouter router;

  /// Shows the app at [location].
  Future<void> pump(
    WidgetTester tester, {
    String location = '/',
    Size size = const Size(390, 844),
    ThemeData? theme,
    Locale locale = const Locale('en'),
    double textScale = 1,
    TextDirection? textDirection,
    bool reduceMotion = false,
    List<LocalizationsDelegate<dynamic>>? localizations,
  }) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    router = GoRouter(initialLocation: location, routes: [$mapShellRoute]);
    addTearDown(router.dispose);
    addTearDown(map.close);
    addTearDown(favorites.close);
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<VisaMapBloc>.value(value: map),
          BlocProvider<TravelDocumentsBloc>.value(value: documents),
          BlocProvider<SettingsBloc>.value(value: settings),
          BlocProvider<FavoritesBloc>.value(value: favorites),
          RepositoryProvider<UrlService>.value(value: links),
        ],
        child: GlassScope(
          child: MaterialApp.router(
            debugShowCheckedModeBanner: false,
            theme: theme ?? AppTheme.standard(),
            locale: locale,
            localizationsDelegates: localizations ?? appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: router,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(textScale),
                disableAnimations: reduceMotion,
              ),
              child: Directionality(
                textDirection: textDirection ?? Directionality.of(context),
                child: child ?? const SizedBox.shrink(),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }
}

/// The tab [label] in the bar, which may be next to a title that is the same.
Finder tabNamed(String label) => _inBar(label).first;

Finder _inBar(String label) => find.descendant(
  of: find.byWidgetPredicate((widget) => widget is GlassTabs),
  matching: find.text(label),
);

/// Opens what the home panel has under a name.
extension OpenSection on WidgetTester {
  /// Opens [label]: a tab in the bar, or a row in the list of the tab
  /// [more].
  Future<void> openSection(String label, {String more = 'More'}) async {
    if (_inBar(label).evaluate().isNotEmpty) {
      await tap(tabNamed(label));
    } else {
      await tap(tabNamed(more));
      await pumpAndSettle();
      await tap(
        find.descendant(of: find.byType(MoreTab), matching: find.text(label)),
      );
    }
    await pumpAndSettle();
  }
}

/// Provides [data] and [documents], as of 2 January 2027, to a [child] that
/// is shown without the map.
Widget withMapData(
  VisaMapData data, {
  required Widget child,
  UrlService? links,
  List<TravelDocument> documents = const [],
}) {
  final bloc = MockVisaMapBloc();
  whenListen(
    bloc,
    const Stream<VisaMapState>.empty(),
    initialState: VisaMapState.ready(readyMap(data, documents)),
  );
  return MultiBlocProvider(
    providers: [
      BlocProvider<VisaMapBloc>.value(value: bloc),
      BlocProvider<FavoritesBloc>.value(value: noFavorites()),
      RepositoryProvider<UrlService>.value(value: links ?? MockUrlService()),
    ],
    child: child,
  );
}

/// What the map shows with [documents] on 2 January 2027.
MapView readyMap(VisaMapData data, List<TravelDocument> documents) =>
    MapView.of(
      data: data,
      documents: documents,
      today: CalendarDate.of(DateTime(2027, 1, 2)),
    );
