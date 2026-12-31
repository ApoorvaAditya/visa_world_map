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
import 'package:visa_world_map/features/friends/application/add_friend.dart';
import 'package:visa_world_map/features/friends/application/delete_friend.dart';
import 'package:visa_world_map/features/friends/application/friend_exchange.dart';
import 'package:visa_world_map/features/friends/application/get_friends.dart';
import 'package:visa_world_map/features/friends/data/repositories/share_codes_impl.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/friends/domain/entities/friends.dart';
import 'package:visa_world_map/features/friends/domain/failures/exchange_failure.dart';
import 'package:visa_world_map/features/friends/domain/failures/friends_failure.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_friends_repository.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_pasteboard.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_text_sharer.dart';
import 'package:visa_world_map/features/friends/domain/services/compare_access.dart';
import 'package:visa_world_map/features/friends/presentation/bloc/friends_bloc.dart';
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

/// Shows fixed friends.
class MockFriendsBloc extends MockBloc<FriendsEvent, FriendsState>
    implements FriendsBloc;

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

/// Keeps friends in memory.
base class MemoryFriendsRepository implements IFriendsRepository {
  /// Creates the repository holding [friends].
  new(this.friends);

  /// What is stored.
  Friends friends;

  /// Set it to make every read fail.
  Option<FriendsFailure> readFailure = const None();

  /// Set it to make every save fail.
  Option<FriendsFailure> saveFailure = const None();

  @override
  Future<Either<FriendsFailure, Friends>> getFriends() =>
      Future.value(readFailure.match(() => right(friends), left));

  @override
  Future<Either<FriendsFailure, Unit>> saveFriends(Friends next) async {
    if (saveFailure case Some(value: final failure)) return left(failure);
    friends = next;
    return right(unit);
  }
}

/// Remembers what was shared.
final class RecordingSharer implements ITextSharer {
  /// The texts that were shared.
  final shared = <String>[];

  /// Where the last share sheet came from.
  Option<ShareOrigin> origin = const None();

  /// Set it to make sharing fail.
  Option<ExchangeFailure> failure = const None();

  @override
  Future<Either<ExchangeFailure, Unit>> share(
    String text, {
    required Option<ShareOrigin> from,
  }) async {
    if (failure case Some(value: final failure)) return left(failure);
    shared.add(text);
    origin = from;
    return right(unit);
  }
}

/// A clipboard with fixed content.
final class FakePasteboard implements IPasteboard {
  /// What was copied.
  Either<ExchangeFailure, Option<String>> content = right(const None());

  @override
  Future<Either<ExchangeFailure, Option<String>>> read() async => content;
}

/// A real bloc of the friends on top of [repository].
FriendsBloc friendsBlocOn(IFriendsRepository repository) => FriendsBloc(
  GetFriends(repository),
  AddFriend(repository, SequentialIdGenerator()),
  DeleteFriend(repository),
);

/// The friends [all]; fails the test if two share a name.
Friends friendsOf(List<Friend> all) =>
    Friends.fromList(all).getOrElse(() => fail('$all'));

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
    List<Friend> friends = const [],
  }) : friendsStore = MemoryFriendsRepository(friendsOf(friends)),
       repository = FixedVisaMapRepository(data),
       favoritesStore = MemoryFavoritesRepository(favoritesOf(favorites)),
       clock = FakeClock(today ?? DateTime(2027, 1, 2, 12)) {
    this.favorites = FavoritesBloc(
      GetFavorites(favoritesStore),
      ToggleFavorite(favoritesStore),
    )..add(const FavoritesEvent.started());
    this.friends = friendsBlocOn(friendsStore)
      ..add(const FriendsEvent.started());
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

  /// Where the friends are kept.
  final MemoryFriendsRepository friendsStore;

  /// The real bloc of the friends.
  late final FriendsBloc friends;

  /// The share sheet.
  final sharer = RecordingSharer();

  /// The clipboard.
  final pasteboard = FakePasteboard();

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
    addTearDown(friends.close);
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<VisaMapBloc>.value(value: map),
          BlocProvider<TravelDocumentsBloc>.value(value: documents),
          BlocProvider<SettingsBloc>.value(value: settings),
          BlocProvider<FavoritesBloc>.value(value: favorites),
          BlocProvider<FriendsBloc>.value(value: friends),
          RepositoryProvider<UrlService>.value(value: links),
          RepositoryProvider<FriendExchange>.value(
            value: FriendExchange(
              ShareCodesImpl(SequentialIdGenerator()),
              sharer,
              pasteboard,
            ),
          ),
          RepositoryProvider<AccessComparer>.value(value: AccessComparer()),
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
      final row = find.descendant(
        of: find.byType(MoreTab),
        matching: find.text(label),
      );
      // Long names at large text can put it below the screen.
      await ensureVisible(row);
      await pumpAndSettle();
      await tap(row);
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
  List<Friend> friends = const [],
}) {
  final friendsBloc = MockFriendsBloc();
  whenListen(
    friendsBloc,
    const Stream<FriendsState>.empty(),
    initialState: FriendsState.ready(friendsOf(friends)),
  );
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
      BlocProvider<FriendsBloc>.value(value: friendsBloc),
      RepositoryProvider<AccessComparer>.value(value: AccessComparer()),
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
