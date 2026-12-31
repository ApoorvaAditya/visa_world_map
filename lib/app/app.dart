import 'package:app_core/app_core.dart';
import 'package:app_url/app_url.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:fpdart/fpdart.dart' show Option;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/app/app_router.dart';
import 'package:visa_world_map/app/haptics_gate.dart';
import 'package:visa_world_map/app/stream_refresh_listenable.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/di/injection.dart';
import 'package:visa_world_map/features/favorites/presentation/bloc/favorites_bloc.dart';
import 'package:visa_world_map/features/friends/application/friend_exchange.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_pasteboard.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_share_codes.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_text_sharer.dart';
import 'package:visa_world_map/features/friends/domain/services/compare_access.dart';
import 'package:visa_world_map/features/friends/presentation/bloc/friends_bloc.dart';
import 'package:visa_world_map/features/reminders/application/schedule_reminders.dart';
import 'package:visa_world_map/features/reminders/presentation/widgets/reminders_sync.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/haptics_preference.dart';
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:visa_world_map/features/settings/presentation/l10n/settings_presentation.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/apple_globe.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/app_theme.dart';

/// Root widget: app-wide settings, theme, localization and routing.
class App extends HookWidget {
  /// Creates the app.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final session = useMemoized<SessionStatus>(getIt.call);
    // Whoever is signed in. The router (and with it every screen and bloc it
    // holds) is rebuilt when the user changes, so nothing of the previous
    // user's session lingers; app-wide settings above it stay.
    final changes = useMemoized(() => session.changes, [session]);
    final current = useStream(changes, initialData: session.state).data;
    final userKey = switch (current) {
      SessionSignedIn(:final user) => user.value,
      SessionSignedOut() || null => null,
    };
    // The router and what refreshes it live as long as the widget; hooks
    // dispose them.
    final refresh = useMemoized(
      () => StreamRefreshListenable(session.changes),
      [session],
    );
    useEffect(() => refresh.dispose, [refresh]);
    final router = useMemoized(
      () => createAppRouter(
        session: session,
        policy: getIt<AuthRoutePolicy>(),
        refreshListenable: refresh,
      ),
      [session, refresh, userKey],
    );
    useEffect(() => router.dispose, [router]);
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              getIt<SettingsBloc>()..add(const SettingsEvent.started()),
        ),
        BlocProvider(
          create: (_) =>
              getIt<TravelDocumentsBloc>()
                ..add(const TravelDocumentsEvent.started()),
        ),
        BlocProvider(
          // Loaded at once, so that the countries do not move when the list
          // is first shown.
          lazy: false,
          create: (_) =>
              getIt<FavoritesBloc>()..add(const FavoritesEvent.started()),
        ),
        BlocProvider(
          create: (_) =>
              getIt<VisaMapBloc>()..add(const VisaMapEvent.started()),
        ),
        BlocProvider(
          create: (_) =>
              getIt<FriendsBloc>()..add(const FriendsEvent.started()),
        ),
        RepositoryProvider<UrlService>(create: (_) => getIt<UrlService>()),
        RepositoryProvider<FriendExchange>(
          create: (_) => FriendExchange(
            getIt<IShareCodes>(),
            getIt<ITextSharer>(),
            getIt<IPasteboard>(),
          ),
        ),
        RepositoryProvider<AccessComparer>(create: (_) => AccessComparer()),
        RepositoryProvider<ScheduleReminders>(
          create: (_) => getIt<ScheduleReminders>(),
        ),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<TravelDocumentsBloc, TravelDocumentsState>(
            listener: (context, state) {
              final documents = switch (state) {
                TravelDocumentsInitial() => null,
                // None, rather than what was shown before: a demo that
                // ended must not stay on the map.
                TravelDocumentsUnavailable() =>
                  const IListConst<TravelDocument>([]),
                TravelDocumentsReady(:final documents) => documents,
              };
              if (documents != null) {
                context.read<VisaMapBloc>().add(
                  VisaMapEvent.documentsChanged(documents),
                );
              }
            },
          ),
          BlocListener<SettingsBloc, SettingsState>(
            // The native splash stays up (see bootstrap) until settings are
            // ready, so the first visible frame already has the user's theme
            // and language.
            listenWhen: (previous, current) => switch ((previous, current)) {
              (SettingsInitial(), SettingsReady()) => true,
              _ => false,
            },
            listener: (_, _) => FlutterNativeSplash.remove(),
          ),
          BlocListener<SettingsBloc, SettingsState>(
            // The names on Apple's globe follow the language of the app from
            // its next start; MapKit has no way to change them sooner.
            listenWhen: (previous, current) => switch ((previous, current)) {
              (
                SettingsReady(settings: final a),
                SettingsReady(settings: final b),
              ) =>
                a.locale != b.locale,
              _ => true,
            },
            listener: (_, state) {
              if (state case SettingsReady(:final settings)) {
                nameGlobePlacesIn(Option.fromNullable(settings.locale.locale))
                    .ignore();
              }
            },
          ),
          BlocListener<SettingsBloc, SettingsState>(
            listener: (_, state) {
              if (state case SettingsReady(:final settings)) {
                HapticsGate.isOpen =
                    settings.haptics == HapticsPreference.system;
              }
            },
          ),
        ],
        child: BlocBuilder<SettingsBloc, SettingsState>(
          // Failures are reported by the settings page; the app only rebuilds
          // when the settings themselves change.
          buildWhen: (previous, current) => switch ((previous, current)) {
            (
              SettingsReady(settings: final a),
              SettingsReady(settings: final b),
            ) =>
              a != b,
            _ => true,
          },
          builder: (context, state) => switch (state) {
            // Hidden behind the native splash; settings load in milliseconds.
            SettingsInitial() => const SizedBox.shrink(),
            SettingsReady(:final settings) => GlassScope(
              child: MaterialApp.router(
                onGenerateTitle: (context) => context.l10n.appTitle,
                theme: AppTheme.standard(settings.palette.colors),
                highContrastTheme: AppTheme.highContrast(
                  settings.palette.colors,
                ),
                locale: settings.locale.locale,
                localizationsDelegates: appLocalizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                routerConfig: router,
                builder: (context, child) =>
                    RemindersSync(child: child ?? const SizedBox.shrink()),
              ),
            ),
          },
        ),
      ),
    );
  }
}
