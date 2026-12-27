// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $mapShellRoute,
  $newDocumentRoute,
  $editDocumentRoute,
];

RouteBase get $mapShellRoute => ShellRouteData.$route(
  factory: $MapShellRouteExtension._fromState,
  routes: [
    GoRouteData.$route(
      path: '/',
      hasOverriddenOnExit: false,
      factory: $MapRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'country/:code',
          hasOverriddenOnExit: false,
          factory: $CountryRoute._fromState,
        ),
      ],
    ),
  ],
);

extension $MapShellRouteExtension on MapShellRoute {
  static MapShellRoute _fromState(GoRouterState state) => const MapShellRoute();
}

mixin $MapRoute on GoRouteData {
  static MapRoute _fromState(GoRouterState state) => const MapRoute();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $CountryRoute on GoRouteData {
  static CountryRoute _fromState(GoRouterState state) =>
      CountryRoute(code: state.pathParameters['code']!);

  CountryRoute get _self => this as CountryRoute;

  @override
  String get location =>
      GoRouteData.$location('/country/${Uri.encodeComponent(_self.code)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $newDocumentRoute => GoRouteData.$route(
  path: '/documents/new',
  hasOverriddenOnExit: false,
  factory: $NewDocumentRoute._fromState,
);

mixin $NewDocumentRoute on GoRouteData {
  static NewDocumentRoute _fromState(GoRouterState state) => NewDocumentRoute(
    kind:
        _$convertMapValue(
          'kind',
          state.uri.queryParameters,
          _$DocumentKindEnumMap._$fromName,
        ) ??
        DocumentKind.visa,
  );

  NewDocumentRoute get _self => this as NewDocumentRoute;

  @override
  String get location => GoRouteData.$location(
    '/documents/new',
    queryParams: {
      if (_self.kind != DocumentKind.visa)
        'kind': _$DocumentKindEnumMap[_self.kind],
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

const _$DocumentKindEnumMap = {
  DocumentKind.passport: 'passport',
  DocumentKind.visa: 'visa',
  DocumentKind.permit: 'permit',
};

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}

extension<T extends Enum> on Map<T, String> {
  T? _$fromName(String? value) =>
      entries.where((element) => element.value == value).firstOrNull?.key;
}

RouteBase get $editDocumentRoute => GoRouteData.$route(
  path: '/documents/edit/:id',
  hasOverriddenOnExit: false,
  factory: $EditDocumentRoute._fromState,
);

mixin $EditDocumentRoute on GoRouteData {
  static EditDocumentRoute _fromState(GoRouterState state) =>
      EditDocumentRoute(id: state.pathParameters['id']!);

  EditDocumentRoute get _self => this as EditDocumentRoute;

  @override
  String get location =>
      GoRouteData.$location('/documents/edit/${Uri.encodeComponent(_self.id)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
