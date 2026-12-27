import 'package:app_core/testing.dart';
import 'package:app_url/app_url.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/settings/presentation/routes/settings_route.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/application/load_visa_map.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/failures/visa_map_failure.dart';
import 'package:visa_world_map/features/visa_map/domain/repositories/i_visa_map_repository.dart';
import 'package:visa_world_map/features/visa_map/domain/services/access_on.dart';
import 'package:visa_world_map/features/visa_map/domain/services/build_timeline.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/app_theme.dart';

/// Records what screens ask of the stored documents.
class MockTravelDocumentsBloc
    extends MockBloc<TravelDocumentsEvent, TravelDocumentsState>
    implements TravelDocumentsBloc;

/// Shows a fixed state of the map.
class MockVisaMapBloc extends MockBloc<VisaMapEvent, VisaMapState>
    implements VisaMapBloc;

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
  }) : repository = FixedVisaMapRepository(data),
       clock = FakeClock(today ?? DateTime(2027, 1, 2, 12)) {
    map = VisaMapBloc(LoadVisaMap(repository), clock)
      ..add(const VisaMapEvent.started())
      ..add(VisaMapEvent.documentsChanged(documents));
    whenListen(
      this.documents,
      const Stream<TravelDocumentsState>.empty(),
      initialState: TravelDocumentsState.ready(documents),
    );
  }

  /// Lets the stored documents go through [states].
  void answerDocuments(
    Stream<TravelDocumentsState> states, {
    TravelDocumentsState initial = const TravelDocumentsState.ready([]),
  }) => whenListen(documents, states, initialState: initial);

  /// Where the map data comes from.
  final FixedVisaMapRepository repository;

  /// The time.
  final FakeClock clock;

  /// The real bloc behind the map.
  late final VisaMapBloc map;

  /// A mock of the stored documents.
  final documents = MockTravelDocumentsBloc();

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
    router = GoRouter(
      initialLocation: location,
      routes: [
        $mapShellRoute,
        $newDocumentRoute,
        $editDocumentRoute,
        $settingsRoute,
      ],
    );
    addTearDown(router.dispose);
    addTearDown(map.close);
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<VisaMapBloc>.value(value: map),
          BlocProvider<TravelDocumentsBloc>.value(value: documents),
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
Finder tabNamed(String label) => find
    .descendant(
      of: find.byWidgetPredicate((widget) => widget is GlassTabs),
      matching: find.text(label),
    )
    .first;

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
    initialState: readyMap(data, documents),
  );
  return MultiBlocProvider(
    providers: [
      BlocProvider<VisaMapBloc>.value(value: bloc),
      RepositoryProvider<UrlService>.value(value: links ?? MockUrlService()),
    ],
    child: child,
  );
}

/// The state of the map with [documents] on 2 January 2027.
VisaMapReady readyMap(VisaMapData data, List<TravelDocument> documents) {
  final today = CalendarDate.of(DateTime(2027, 1, 2));
  return VisaMapReady(
    data: data,
    documents: documents,
    today: today,
    preview: const None(),
    access: accessOn(today, documents, data.catalog),
    timeline: buildTimeline(today, documents, data.catalog),
    filter: const {},
  );
}
