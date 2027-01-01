import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/widgets.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:go_router/go_router.dart';
import 'package:visa_world_map/design_system/drawer_route.dart';
import 'package:visa_world_map/features/friends/presentation/pages/compare_page.dart';
import 'package:visa_world_map/features/friends/presentation/pages/friend_form_page.dart';
import 'package:visa_world_map/features/friends/presentation/pages/friends_page.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/settings/presentation/pages/settings_page.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/visa_advice.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/about_data_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/country_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/day_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/document_form_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/document_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/home_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/idea_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/map_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/map_scene.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/plan_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/search_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/timeline_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/trip_page.dart';

part 'map_route.g.dart';

/// The map, with drawers over it.
///
/// Every page of the app is a drawer in this one navigator, and all of them
/// are below `/`, so an address always has the first drawer under it. Open
/// them with `push`, so that closing one goes back to the one before.
@TypedShellRoute<MapShellRoute>(
  routes: [
    TypedGoRoute<MapRoute>(
      path: '/',
      routes: [
        TypedGoRoute<CountryRoute>(path: 'country/:code'),
        TypedGoRoute<TripRoute>(path: 'country/:code/trip'),
        TypedGoRoute<NewTripRoute>(path: 'trip'),
        TypedGoRoute<TimelineRoute>(path: 'timeline'),
        TypedGoRoute<DayRoute>(path: 'timeline/:date'),
        TypedGoRoute<PlanRoute>(path: 'plan'),
        TypedGoRoute<VisaRoute>(path: 'plan/:issuer'),
        TypedGoRoute<PermitRoute>(path: 'plan/:issuer/permit'),
        TypedGoRoute<SearchRoute>(path: 'search'),
        TypedGoRoute<NewDocumentRoute>(path: 'documents/new'),
        TypedGoRoute<EditDocumentRoute>(path: 'documents/edit/:id'),
        // After `new`, which would be an id otherwise.
        TypedGoRoute<DocumentRoute>(path: 'documents/:id'),
        TypedGoRoute<FriendsRoute>(path: 'friends'),
        TypedGoRoute<NewFriendRoute>(path: 'friends/new'),
        TypedGoRoute<CompareRoute>(path: 'friends/compare'),
        TypedGoRoute<SettingsRoute>(
          path: 'settings',
          routes: [TypedGoRoute<AboutDataRoute>(path: 'about')],
        ),
      ],
    ),
  ],
)
class MapShellRoute extends ShellRouteData {
  /// Creates the route.
  const new();

  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) =>
      MapPage(
        scene: _sceneAt(state.uri),
        drawers: navigator,
        isHome: state.uri.pathSegments.isEmpty,
        isTimeline: switch (state.uri.pathSegments) {
          ['timeline'] => true,
          _ => false,
        },
      );
}

/// What the map shows behind the page at [address]. `None` for pages that
/// have nothing to do with the map, which leave it as it is.
Option<MapScene> _sceneAt(Uri address) => switch (address.pathSegments) {
  [] || ['timeline'] || ['plan'] || ['friends'] => const Some(MapScene.today()),
  ['country', final code] => Some(
    _placeIn(code).match(MapScene.today, MapScene.country),
  ),
  ['timeline', final date] => Some(
    CalendarDate.parse(date)
        .match((_) => const MapScene.today(), MapScene.later),
  ),
  ['plan', final issuer] => Some(
    _issuerIn(issuer).match(
      MapScene.today,
      (issuer) => MapScene.withIdea(IdeaKind.visa, issuer),
    ),
  ),
  ['plan', final issuer, 'permit'] => Some(
    _issuerIn(issuer).match(
      MapScene.today,
      (issuer) => MapScene.withIdea(IdeaKind.permit, issuer),
    ),
  ),
  ['friends', 'compare'] => Some(
    MapScene.friends(_idsIn(address.queryParameters[CompareRoute.parameter])),
  ),
  ['documents', final id] when id != 'new' => Some(
    UniqueId.create(id).match((_) => const MapScene.today(), MapScene.document),
  ),
  _ => const None(),
};

/// The place that an address names, in any case of letters.
Option<PlaceCode> _placeIn(String code) =>
    PlaceCode.create(code.toUpperCase()).toOption();

/// The country or zone that an address names.
Option<Issuer> _issuerIn(String name) => Zone.values
    .where((zone) => zone.name == name)
    .firstOption
    .map<Issuer>(Issuer.zone)
    .alt(() => _placeIn(name).map(Issuer.country));

/// How an address names [issuer], the other way round from [_issuerIn].
String _nameOf(Issuer issuer) => switch (issuer) {
  IssuerCountry(:final code) => code.value,
  IssuerZone(:final zone) => zone.name,
};

Page<void> _drawer(GoRouterState state, DrawerKind kind, Widget child) =>
    DrawerPage(key: state.pageKey, kind: kind, child: child);

/// `/`: lists of countries and documents, and what else there is.
class MapRoute extends GoRouteData with $MapRoute {
  /// Creates the route.
  const new();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _drawer(state, DrawerKind.map, const HomePanel());
}

/// `/country/MEX`: one country.
class CountryRoute extends GoRouteData with $CountryRoute {
  /// Creates the route to the country with [code].
  const new({required this.code});

  /// Three-letter code.
  final String code;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _drawer(
    state,
    DrawerKind.map,
    // Another country starts at its top.
    CountryPanel(key: ValueKey(code), code: _placeIn(code)),
  );
}

/// `/country/MEX/trip`: whether your documents are good for a trip there.
class TripRoute extends GoRouteData with $TripRoute {
  /// Creates the route to a trip to the country with [code].
  const new({required this.code});

  /// Three-letter code.
  final String code;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _drawer(state, DrawerKind.map, TripPage(code: _placeIn(code)));
}

/// `/trip`: whether your documents are good for a trip to a country that is
/// picked on the page.
class NewTripRoute extends GoRouteData with $NewTripRoute {
  /// Creates the route.
  const new();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _drawer(state, DrawerKind.map, const TripPage.anywhere());
}

/// `/timeline`: what has changed and what will, with the map of any day.
class TimelineRoute extends GoRouteData with $TimelineRoute {
  /// Creates the route.
  const new();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _drawer(state, DrawerKind.map, const TimelinePage());
}

/// `/plan`: which visa or residence permit to get next.
class PlanRoute extends GoRouteData with $PlanRoute {
  /// Creates the route.
  const new();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _drawer(state, DrawerKind.map, const PlanPage());
}

/// `/timeline/2027-02-15`: what changes on a day, with the map of that day.
class DayRoute extends GoRouteData with $DayRoute {
  /// Creates the route to [date], written as in the address.
  const new({required this.date});

  /// Creates the route to [date].
  factory of(CalendarDate date) => DayRoute(date: date.iso);

  /// The day, such as `2027-02-15`.
  final String date;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _drawer(
    state,
    DrawerKind.map,
    DayPage(CalendarDate.parse(date).toOption()),
  );
}

/// `/plan/USA` or `/plan/schengen`: what a visa opens, with the map as it would
/// be.
class VisaRoute extends GoRouteData with $VisaRoute {
  /// Creates the route to the visa of [issuer], written as in the address.
  const new({required this.issuer});

  /// Creates the route to the visa of [issuer].
  factory of(Issuer issuer) => VisaRoute(issuer: _nameOf(issuer));

  /// Three-letter code of a country, or the name of a zone.
  final String issuer;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _drawer(
    state,
    DrawerKind.map,
    IdeaPage(IdeaKind.visa, _issuerIn(issuer)),
  );
}

/// `/plan/USA/permit`: the same for a residence permit.
class PermitRoute extends GoRouteData with $PermitRoute {
  /// Creates the route to the permit of [issuer], written as in the address.
  const new({required this.issuer});

  /// Creates the route to the permit of [issuer].
  factory of(Issuer issuer) => PermitRoute(issuer: _nameOf(issuer));

  /// Three-letter code of a country, or the name of a zone.
  final String issuer;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _drawer(
    state,
    DrawerKind.map,
    IdeaPage(IdeaKind.permit, _issuerIn(issuer)),
  );
}

/// `/search`: finds a country.
class SearchRoute extends GoRouteData with $SearchRoute {
  /// Creates the route.
  const new();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _drawer(state, DrawerKind.page, const SearchPage());
}

/// `/settings`: colours and language.
class SettingsRoute extends GoRouteData with $SettingsRoute {
  /// Creates the route.
  const new();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _drawer(state, DrawerKind.page, const SettingsPage());
}

/// `/settings/about`: where the data comes from.
class AboutDataRoute extends GoRouteData with $AboutDataRoute {
  /// Creates the route.
  const new();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _drawer(state, DrawerKind.page, const AboutDataPage());
}

/// What a new document starts as.
enum DocumentKind {
  /// A passport.
  passport,

  /// A visa.
  visa,

  /// A residence permit.
  permit,
}

/// `/documents/new`: form for a new document.
class NewDocumentRoute extends GoRouteData with $NewDocumentRoute {
  /// Creates the route to a form for a document of [kind].
  const new({this.kind = DocumentKind.visa});

  /// What the form starts with.
  final DocumentKind kind;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _drawer(
    state,
    DrawerKind.page,
    DocumentFormPage(DocumentFormTarget.newDocument(kind)),
  );
}

/// `/documents/<id>`: what a document does for you.
class DocumentRoute extends GoRouteData with $DocumentRoute {
  /// Creates the route to the document with [id].
  const new({required this.id});

  /// Identifier of the document.
  final String id;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _drawer(
    state,
    DrawerKind.map,
    DocumentPage(UniqueId.create(id).toOption()),
  );
}

/// `/documents/edit/<id>`: form for an existing document.
class EditDocumentRoute extends GoRouteData with $EditDocumentRoute {
  /// Creates the route to the form for the document with [id].
  const new({required this.id});

  /// Identifier of the document.
  final String id;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _drawer(
    state,
    DrawerKind.page,
    DocumentFormPage(DocumentFormTarget.existing(id)),
  );
}

/// `/friends`: your friends, and whom of them to compare with.
class FriendsRoute extends GoRouteData with $FriendsRoute {
  /// Creates the route.
  const new();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _drawer(state, DrawerKind.map, const FriendsPage());
}

/// `/friends/new`: form that adds a friend from their code.
class NewFriendRoute extends GoRouteData with $NewFriendRoute {
  /// Creates the route.
  const new();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _drawer(state, DrawerKind.page, const FriendFormPage());
}

/// `/friends/compare?with=<id>,<id>`: where you and friends can all go.
class CompareRoute extends GoRouteData with $CompareRoute {
  /// Creates the route to the comparison with [friends]: their ids with commas
  /// in between.
  const new({@TypedQueryParameter(name: parameter) this.friends = ''});

  /// Creates the route to the comparison with the friends with [ids].
  factory of(Iterable<UniqueId> ids) =>
      CompareRoute(friends: [for (final id in ids) id.value].join(','));

  /// Name of [friends] in the address.
  static const String parameter = 'with';

  /// Ids of the friends, with commas in between.
  final String friends;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _drawer(state, DrawerKind.map, ComparePage(_idsIn(friends)));
}

/// The ids that an address names; what is not one is left out.
ISet<UniqueId> _idsIn(String? names) => {
  for (final name in (names ?? '').split(','))
    ?UniqueId.create(name).toOption().toNullable(),
}.lock;
