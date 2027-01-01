// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$mapShellRoute];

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
        GoRouteData.$route(
          path: 'country/:code/trip',
          hasOverriddenOnExit: false,
          factory: $TripRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'trip',
          hasOverriddenOnExit: false,
          factory: $NewTripRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'timeline',
          hasOverriddenOnExit: false,
          factory: $TimelineRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'timeline/:date',
          hasOverriddenOnExit: false,
          factory: $DayRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'plan',
          hasOverriddenOnExit: false,
          factory: $PlanRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'plan/:issuer',
          hasOverriddenOnExit: false,
          factory: $VisaRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'plan/:issuer/permit',
          hasOverriddenOnExit: false,
          factory: $PermitRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'search',
          hasOverriddenOnExit: false,
          factory: $SearchRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'documents/new',
          hasOverriddenOnExit: false,
          factory: $NewDocumentRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'documents/edit/:id',
          hasOverriddenOnExit: false,
          factory: $EditDocumentRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'documents/:id',
          hasOverriddenOnExit: false,
          factory: $DocumentRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'friends',
          hasOverriddenOnExit: false,
          factory: $FriendsRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'friends/new',
          hasOverriddenOnExit: false,
          factory: $NewFriendRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'friends/compare',
          hasOverriddenOnExit: false,
          factory: $CompareRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'settings',
          hasOverriddenOnExit: false,
          factory: $SettingsRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'about',
              hasOverriddenOnExit: false,
              factory: $AboutDataRoute._fromState,
            ),
          ],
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

mixin $TripRoute on GoRouteData {
  static TripRoute _fromState(GoRouterState state) =>
      TripRoute(code: state.pathParameters['code']!);

  TripRoute get _self => this as TripRoute;

  @override
  String get location =>
      GoRouteData.$location('/country/${Uri.encodeComponent(_self.code)}/trip');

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

mixin $NewTripRoute on GoRouteData {
  static NewTripRoute _fromState(GoRouterState state) => const NewTripRoute();

  @override
  String get location => GoRouteData.$location('/trip');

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

mixin $TimelineRoute on GoRouteData {
  static TimelineRoute _fromState(GoRouterState state) => const TimelineRoute();

  @override
  String get location => GoRouteData.$location('/timeline');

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

mixin $DayRoute on GoRouteData {
  static DayRoute _fromState(GoRouterState state) =>
      DayRoute(date: state.pathParameters['date']!);

  DayRoute get _self => this as DayRoute;

  @override
  String get location =>
      GoRouteData.$location('/timeline/${Uri.encodeComponent(_self.date)}');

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

mixin $PlanRoute on GoRouteData {
  static PlanRoute _fromState(GoRouterState state) => const PlanRoute();

  @override
  String get location => GoRouteData.$location('/plan');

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

mixin $VisaRoute on GoRouteData {
  static VisaRoute _fromState(GoRouterState state) =>
      VisaRoute(issuer: state.pathParameters['issuer']!);

  VisaRoute get _self => this as VisaRoute;

  @override
  String get location =>
      GoRouteData.$location('/plan/${Uri.encodeComponent(_self.issuer)}');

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

mixin $PermitRoute on GoRouteData {
  static PermitRoute _fromState(GoRouterState state) =>
      PermitRoute(issuer: state.pathParameters['issuer']!);

  PermitRoute get _self => this as PermitRoute;

  @override
  String get location => GoRouteData.$location(
    '/plan/${Uri.encodeComponent(_self.issuer)}/permit',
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

mixin $SearchRoute on GoRouteData {
  static SearchRoute _fromState(GoRouterState state) => const SearchRoute();

  @override
  String get location => GoRouteData.$location('/search');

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

mixin $DocumentRoute on GoRouteData {
  static DocumentRoute _fromState(GoRouterState state) =>
      DocumentRoute(id: state.pathParameters['id']!);

  DocumentRoute get _self => this as DocumentRoute;

  @override
  String get location =>
      GoRouteData.$location('/documents/${Uri.encodeComponent(_self.id)}');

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

mixin $FriendsRoute on GoRouteData {
  static FriendsRoute _fromState(GoRouterState state) => const FriendsRoute();

  @override
  String get location => GoRouteData.$location('/friends');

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

mixin $NewFriendRoute on GoRouteData {
  static NewFriendRoute _fromState(GoRouterState state) =>
      const NewFriendRoute();

  @override
  String get location => GoRouteData.$location('/friends/new');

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

mixin $CompareRoute on GoRouteData {
  static CompareRoute _fromState(GoRouterState state) =>
      CompareRoute(friends: state.uri.queryParameters['with'] ?? '');

  CompareRoute get _self => this as CompareRoute;

  @override
  String get location => GoRouteData.$location(
    '/friends/compare',
    queryParams: {if (_self.friends != '') 'with': _self.friends},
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

mixin $SettingsRoute on GoRouteData {
  static SettingsRoute _fromState(GoRouterState state) => const SettingsRoute();

  @override
  String get location => GoRouteData.$location('/settings');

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

mixin $AboutDataRoute on GoRouteData {
  static AboutDataRoute _fromState(GoRouterState state) =>
      const AboutDataRoute();

  @override
  String get location => GoRouteData.$location('/settings/about');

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
