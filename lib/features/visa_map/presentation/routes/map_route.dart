import 'package:flutter/widgets.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:go_router/go_router.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/country_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/document_form_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/home_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/map_page.dart';

part 'map_route.g.dart';

/// The map, with one of its panels on top.
@TypedShellRoute<MapShellRoute>(
  routes: [
    TypedGoRoute<MapRoute>(
      path: '/',
      routes: [TypedGoRoute<CountryRoute>(path: 'country/:code')],
    ),
  ],
)
class MapShellRoute extends ShellRouteData {
  /// Creates the route.
  const new();

  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) =>
      MapPage(
        selected: Option.fromNullable(state.pathParameters['code'])
            .flatMap(_placeIn),
        panel: navigator,
      );
}

/// `/`: lists of countries, documents and changes.
class MapRoute extends GoRouteData with $MapRoute {
  /// Creates the route.
  const new();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _panel(state, const HomePanel());
}

/// `/country/MEX`: one country.
class CountryRoute extends GoRouteData with $CountryRoute {
  /// Creates the route to the country with [code].
  const new({required this.code});

  /// Three-letter code.
  final String code;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _panel(state, CountryPanel(code: _placeIn(code)));
}

/// The place that an address names, in any case of letters.
Option<PlaceCode> _placeIn(String code) =>
    PlaceCode.create(code.toUpperCase()).toOption();

/// Panels swap with a short fade: they share one sheet, so sliding would
/// look as if the sheet itself moved.
Page<void> _panel(GoRouterState state, Widget child) => CustomTransitionPage(
  key: state.pageKey,
  transitionDuration: const Duration(milliseconds: 180),
  reverseTransitionDuration: const Duration(milliseconds: 180),
  transitionsBuilder: (_, animation, secondary, child) => FadeTransition(
    opacity: animation,
    child: FadeTransition(opacity: ReverseAnimation(secondary), child: child),
  ),
  child: child,
);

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
@TypedGoRoute<NewDocumentRoute>(path: '/documents/new')
class NewDocumentRoute extends GoRouteData with $NewDocumentRoute {
  /// Creates the route to a form for a document of [kind].
  const new({this.kind = DocumentKind.visa});

  /// What the form starts with.
  final DocumentKind kind;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      DocumentFormPage(DocumentFormTarget.newDocument(kind));
}

/// `/documents/edit/<id>`: form for an existing document.
@TypedGoRoute<EditDocumentRoute>(path: '/documents/edit/:id')
class EditDocumentRoute extends GoRouteData with $EditDocumentRoute {
  /// Creates the route to the form for the document with [id].
  const new({required this.id});

  /// Identifier of the document.
  final String id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      DocumentFormPage(DocumentFormTarget.existing(id));
}
