# Visado AI Agent Guidelines

World map of where your passports, visas and residence permits let you go.
Built from the Flutter template, following Domain-Driven Design (Resocoder style) with Clean
Architecture layers. Goal: **invalid states are unrepresentable** (the Rust
ethos): if a state is invalid, neither the user nor the code can construct
it, because the type system does not allow it. The app therefore never
crashes on bad data, configuration, storage or network errors. Every rule
below serves that goal.

Toolchain is pinned with FVM (`.fvmrc`, Flutter 3.50 / Dart 3.14). Always run
tools through it: `fvm flutter ...`, `fvm dart ...`.

## Repository layout

The repo is a **pub workspace**: the app at the root plus packages in
`packages/`, sharing one lockfile.

```
├── lib/                       # the app (see below)
├── packages/
│   ├── app_core/              # shared kernel: pure Dart interfaces & types
│   ├── app_theme/             # design tokens (ThemeExtensions) for app and packages
│   └── world_globe/           # Apple's globe with coloured land (Swift, ADR 0023)
├── config/<env>.json          # build-time config per environment
├── flavorizr.yaml             # native flavors (Android, iOS, macOS)
├── integration_test/          # device entry point of the end-to-end flow
├── test/                      # unit, bloc, widget, golden tests (mirrors lib/)
├── bricks/feature/            # mason brick: generates and wires a feature
├── tool/                      # check_coverage, check_packages, build_release,
│                              # rename_app, install_hooks, pseudo_localizations
├── analysis/strict.yaml       # the one analyzer configuration (app + packages)
├── docs/                      # architecture.md (diagrams), adr/ (decisions)
├── .githooks/pre-commit       # format + analyze (opt in: tool/install_hooks.dart)
├── mason.yaml, flutter_native_splash.yaml, l10n.yaml
└── .github/                   # workflows (ci, release, visa-data-sync), dependabot.yml
```

The app uses two optional capability packages in `packages/`: `app_responsive`
and `app_url` (the template's others were pruned). Each is an injectable
micro-package (`@InjectableInit.microPackage()`).
To opt in to another: add the path dependency, list the generated
`App<Name>PackageModule` in `@InjectableInit(externalPackageModulesBefore:
[...])` in `lib/di/injection.dart` (or `externalPackageModulesAfter` when it
needs app services such as `KeyValueStorageFactory`, `AppLogger` or an
app-registered settings interface; each package's README says which), then run
build_runner. Packages bundle no vendor backend for analytics or flags: the
app supplies an adapter behind the interface. Each package has its own README
and is held to 100% coverage by `tool/check_packages.dart`.

`world_globe` is a Flutter plugin, not a micro-package. Only `apple_globe.dart`
imports it. After changing how its Swift code paints, run
`packages/world_globe/tool/check_painting.sh` (needs a Mac).

### `packages/app_core` (pure Dart, no Flutter)

Everything the app *and* optional packages share: `ValueFailure<T>`,
`UseCase<F, R, P>` / `NoParams`, `AppEnvironment`, `AppInfo`, `AppVersion`, the
validated values `HttpUrl`, `AccessToken`, `UniqueId`, `SessionUserId`,
`ClientErrorStatus`, `ServerErrorStatus`, `NetworkFailure`, and the service
interfaces `AppLogger` (with `PiiScrubber`, `LogPolicy`), `CrashReporter`,
`KeyValueStorage(Factory)` / `StorageNamespace` / `StorageScope`,
`SecureStorage`, `ConnectivityService`, `AccessTokenProvider`,
`TokenRefresher`, `SessionExpiryListener`, `SessionStatus`,
`AuthRoutePolicy`, `AppLifecycle`, `Clock`, `IdGenerator`, `RandomSource`.
Test doubles (`FakeStorage`, `FakeClock`, `SequentialIdGenerator`,
`FixedRandomSource`) are in `package:app_core/testing.dart`. Import the rest
via the barrel: `import 'package:app_core/app_core.dart';`.

### `lib/`

```
lib/
├── main.dart                  # calls bootstrap()
├── bootstrap.dart             # composition root
├── app/                       # App widget, router, not-found & startup-error screens
├── config/                    # AppConfig (validated --dart-define values)
├── di/                        # get_it + injectable entry point
├── infrastructure/            # implementations of app_core interfaces
│   ├── app/                   # AppInfo (package_info_plus), AppLifecycle
│   ├── logging/               # console logger, crash-reporting decorator
│   ├── network/               # Dio module, interceptors, guardNetwork, connectivity
│   ├── reporting/             # Sentry / no-op CrashReporter
│   └── storage/               # Hive KeyValueStorage, flutter_secure_storage
├── l10n/                      # arb/ (source), gen/ (generated), helpers
├── design_system/             # Adaptive* widgets and drawers: Apple's look on Apple and web, Material on Android
├── theme/                     # AppTheme, BuildContext extensions (tokens: app_theme)
└── features/<feature>/
    ├── domain/{entities,value_objects,failures,repositories}/
    ├── application/           # one file per use case
    ├── data/{datasources,models,repositories}/ + <feature>_data_module.dart
    └── presentation/{bloc,pages,widgets,routes,l10n}/
```

Features: `visa_map` (map, countries, timeline, plan, trip check),
`travel_documents` (the user's passports, visas and permits, and the demo mode,
ADR 0031), `favorites` (countries with a star), `friends` (where you and friends
can all go, ADR 0034), `reminders` (notifications
before a document ends, ADR 0032), `places` (codes, names and flags) and
`settings` (map colours, language, reminders, consumed by the `App` root). Visa rules
and map shapes are assets made by `tool/data/`; `accessOn` is the only code
that decides how you get into a country (ADR 0017), also for a visa
or permit the user could get (`visa_advice.dart`, ADR 0020).

## Layers

| Layer | Folder | May import | Notes |
|-------|--------|------------|-------|
| Domain | `features/<f>/domain/` | pure Dart, `app_core`, `fpdart`, `fast_immutable_collections`, `freezed_annotation`, `meta` | Entities, value objects, failures, repository interfaces. No Flutter. |
| Application | `features/<f>/application/` | domain, `app_core`, `injectable` | Use cases. No Flutter, no storage/network packages. |
| Data | `features/<f>/data/` | anything except presentation | Data sources, DTOs, repository implementations. **The adapter boundary:** third-party calls (that may throw) are wrapped here and returned as failures. |
| Presentation | `features/<f>/presentation/` | application, domain, Flutter | Blocs, pages, widgets, routes, failure→text mapping. |

Dependencies point inward: presentation → application → domain ← data.

## Principle: make invalid states unrepresentable

Before adding a type, field, parameter or method, ask: *which values or call
sequences does this allow that make no sense?* Then change the type so they
cannot be written. Prefer a compile error over a runtime check, and a runtime
check at the boundary over one deep inside.

| Instead of | Use | Example here |
|------------|-----|--------------|
| A primitive with rules (`String id`, `Uri url`, `int status`) | A value object with a private constructor and `static create` returning `Either` | `AppVersion`, `HttpUrl`, `AccessToken` |
| An `int`/`String` from a known range | A range type built from `Option`-returning `fromCode` | `ClientErrorStatus` (4xx only) |
| A string from a closed set (language, namespace, environment) | An `enum` | `AppLanguage`, `AppStorageNamespace`, `AppEnvironment` |
| Nullable fields / bool flags whose combinations matter | A `sealed` union, one variant per legal combination | `SettingsState`, `ValueFailure` |
| `null` for "absent" | `Option<T>`; an explicit `empty()` state in blocs | brick's `XState.empty()` |
| `initialize()` that must be called before use | **Typestate**: an async `static` constructor that returns an already-initialised object | `HiveKeyValueStorageFactory.create`, `SentryCrashReporter.start` |
| Throwing on bad input | Returning `Either` / `Option` | every `create` |
| Disabling a button and *also* validating on tap | Hold the parsed value object; enable the action only when it exists | brick's `_TitleForm` |
| A stored field that follows from others (a status next to the list it comes from) | One type that keeps the source and derives the rest in its only constructor | `MapView`, `PlaceAccess`, `VisaComparison` |
| An empty list that means "failed to load" | A state of its own | `TravelDocumentsUnavailable` |
| Data files that refer to each other | A `create` that rejects what does not fit together | `VisaCatalog`, `PassportRules` |
| Documenting "must be one of …" | A test that keeps two closed sets in sync | `AppLanguage` vs ARB files |

Rules of thumb:

- Constructors that skip validation are private. Test helpers obtain values
  through `create` (`getOrElse((f) => fail(...))`), never through a backdoor.
- Raw, unvalidated data only exists in DTOs at the data boundary; `toDomain()`
  returns `Option`/`Either`.
- Secrets get a type whose `toString` is redacted (`AccessToken`). Never
  string-interpolate them; read `.value` only where they are sent.
- When a type change breaks many call sites, that is the point: fix them,
  don't add a loophole.

## Rules

### 1. Value objects are always valid and never throw

Private constructor + `static create` returning `Either<ValueFailure<T>, VO>`.
Operations that could produce an invalid value also return `Either`. Expose
`canX` getters so the UI can disable impossible actions up front.

Value objects are **freezed** classes (equality, `hashCode`, `toString` for
free) whose only constructor is library-private, with `copyWith` disabled
(it would let callers skip validation):

```dart
@Freezed(copyWith: false)
abstract class CounterValue with _$CounterValue {
  const CounterValue._();
  const factory CounterValue._internal(int value) = _CounterValue;

  static const CounterValue zero = CounterValue._internal(0);

  static Either<ValueFailure<int>, CounterValue> create(int input) =>
      switch (input) {
        < min => left(ValueFailure.belowMinimum(failedValue: input, min: min)),
        > max => left(ValueFailure.aboveMaximum(failedValue: input, max: max)),
        _ => right(CounterValue._internal(input)),
      };

  Either<ValueFailure<int>, CounterValue> increment() => create(value + 1);
}
```

`test/architecture/invalid_states_test.dart` enforces this by scanning the
source: a type with a smart constructor (`create`, `fromCode`, `fromList`,
`parse`, `between`) or a private `_internal` one may not have a public constructor with arguments or a generated
`copyWith`, `@immutable` is only for the documented exceptions, and equality
is never hand-written. Make a type unrepresentable-by-construction rather than
extending its allowlists. Also: `NonEmptyList` (app_core) for "has at least
one" (a `loaded` state must not be able to hold an empty list), sealed types
for facts that go together (`ReviewHistory`: no launches without a first
launch), and `AppConfig` is built only by `parse` (cleartext `http` API is
rejected outside development).

A secret's type overrides `toString` with a redacted one (`AccessToken`);
freezed leaves a hand-written `toString` alone. Do not recreate `==`,
`hashCode` or `copyWith` by hand.

- **Never** add `.unsafe`, public unvalidated constructors, or `!` escapes.
- Entities hold value objects, never raw primitives.
- **Collections in value types are immutable types**, never `List`, `Set`
  or `Map`: a Dart list compares by identity and can be changed in place, so
  a value object holding one changes when whoever built it changes their
  list, and its unmodifiable view throws on `add`. Keep an `IList`, `ISet`
  or `IMap` (fast_immutable_collections) or a `NonEmptyList`, built with
  `.lock` from what `create` was given (`create` may take a plain `List`).
  They copy, have no method that changes them (`add` returns a new one) and
  compare by their elements. `test/architecture/immutable_collections_test.dart`
  fails on a `List`/`Set`/`Map`/`Iterable` field of a freezed class (JSON
  DTOs with `fromJson` excepted: their shape is the wire format), on a
  `final` one in an `@immutable` or `_internal` class, and on freezed's
  `makeCollectionsUnmodifiable` turned off. There is no annotation that does
  this: `@immutable` (meta) only checks that fields are `final`, not what is
  inside them, and freezed's `makeCollectionsUnmodifiable` (on by default)
  wraps the caller's list in a view, so it still changes with it.
- Adding a `ValueFailure` variant is intentional churn: every exhaustive
  `switch` over it must handle the new case.
- Tests get valid instances via `X.create(v).getOrElse((f) => fail('$f'))`
  (see `test/helpers/fixtures.dart`).

### 2. Errors are values: `Either` and `Option`

- Use cases and repositories return `Future<Either<FeatureFailure, T>>`. Use
  `Unit`/`unit` for "no value", never `void`: `Either<F, void>` cannot be
  matched, compared or stored. Only things that cannot meaningfully fail or
  that nobody acts on (logging, telemetry, `dispose`) return `void`.
- Anything that can fail returns an `Either`, including storage
  (`KeyValueStorage`, `SecureStorage`: `StorageFailure.unavailable` /
  `corrupted`), notifications, shortcuts, opening the store page, and so on.
  Each package has its own small failure union.
- Every `Either`-returning interface method is `@useResult` (package:meta), so
  a call that drops the result is an analyzer error. To ignore one on purpose
  write `final _ = await call();` and say why (best-effort writes).
- Absence is `Option<T>`, not `null`, across layer boundaries.
- Chain with `TaskEither` (`flatMap`/`mapLeft`/`orElse`); handle with
  `match`/`fold` or pattern-match `Left(:value)` / `Right(:value)`.
- Data sources never throw either: they return `Either<StorageFailure, ...>`
  (storage) or run the library call through a guard (`TaskEither.tryCatch`,
  `guardNetwork`) and return a failure. Repositories map that failure to the
  feature's failure, logging it through `AppLogger`. The only `catch` blocks
  live in these adapters, around third-party calls.
- JSON is decoded with `decodeJsonObject` / `decodeJsonList` /
  `decodeJsonModel` (app_core), which return an `Option`: no `jsonDecode(...)
  as Map`, because a failed cast throws.
- No `!`, no `as`, no `throw`, no `late` (except the documented typestate
  subscriptions). Pattern-match instead. `test/architecture/footguns_test.dart`
  scans for these and lists the few justified exceptions.
- Network calls go through `guardNetwork(() => api.call())`, which maps every
  Dio/parse error to a `NetworkFailure`; feature failures wrap it
  (`XFailure.network(NetworkFailure)`).
- Failures carry no user-facing text; presentation maps them to l10n strings
  (`NetworkFailure.message(l10n)` is shared).
- When a stored value is corrupt, prefer recovering (fall back to defaults,
  overwrite on next save) over blocking the user; still report the failure.

### 3. freezed for all data classes and unions

Use freezed for entities, DTOs, failures, value objects, bloc events and
states. Never equatable, never hand-written `==`/`hashCode`/`copyWith`.
Exceptions, all because freezed cannot express them:

- `ThemeExtension`s (the framework dictates `copyWith`/`lerp`).
- Sealed hierarchies whose *variants* carry the invariant and must stay
  publicly matchable (`AnalyticsValue`, `ImageSemantics`): a freezed variant
  has a public constructor, which would bypass validation. Keep those
  `@immutable`, with a private constructor and a documented `==`.

```dart
@freezed
abstract class Counter with _$Counter {            // data class → abstract
  const factory Counter({required String id, required CounterValue value}) =
      _Counter;
}

@freezed
sealed class CounterFailure with _$CounterFailure { // union → sealed
  const factory CounterFailure.storage() = CounterStorageFailure;
  const factory CounterFailure.invalidValue(ValueFailure<int> f) =
      CounterInvalidValueFailure;
}
```

Name union variant classes with the feature prefix (`NetworkTimeout`,
`SettingsStorageFailure`) so barrel exports never collide.

**Dart 3.14 syntax:** `dart fix` rewrites constructors to the new forms
(`const new(...)`, `const factory storage() = ...`, `new create() : this(...)`,
empty class bodies as `;`). freezed, injectable and json_serializable support
them; either form is fine in new code.

### 4. Exhaustive `switch`, never `is` chains or `default`

Blocs register one handler and switch over the sealed event:

```dart
on<CounterEvent>(_onEvent, transformer: sequential());

Future<void> _onEvent(CounterEvent event, Emitter<CounterState> emit) =>
    switch (event) {
      CounterStarted() => _onStarted(emit),
      CounterIncrementPressed() => _run(_incrementCounter, emit),
      CounterDecrementPressed() => _run(_decrementCounter, emit),
    };
```

Widgets switch over state:

```dart
builder: (context, state) => switch (state) {
  CounterInitial() || CounterLoading() => const _Loading(),
  CounterLoaded(:final counter) => _Loaded(counter: counter),
  CounterError(:final failure) => _Error(failure: failure),
},
```

`no_default_cases` is enabled so new variants break the build until handled.
Every error state must offer a way out (retry, or keep the last good value
and report the failure, as `SettingsBloc` does).

### 5. Interfaces everywhere, wired by injectable

- Every repository, data source and service is an `abstract interface class`;
  consumers depend only on the interface.
- Shared services: interface in `app_core`, implementation in
  `lib/infrastructure/<area>/` annotated `@LazySingleton(as: Interface)` (or a
  `@module` method when the choice depends on config, e.g. `ReportingModule`).
- Feature code never depends on a library type (`HiveInterface`, `Dio`,
  `FlutterSecureStorage`, Sentry `Hub`, ...). The single exception: Retrofit
  API clients take `Dio`, and they sit behind the feature's data-source
  interface.
- Async setup happens before `runApp`, and **as part of construction**
  (typestate): an async `static` constructor annotated `@factoryMethod` +
  `@preResolve`, or a `@preResolve` module method. Don't put `initialize()`
  on an interface; an uninitialised instance must not exist.
- When the production constructor uses globals (`Hive`, `WidgetsBinding`),
  add a `@factoryMethod` named constructor for DI and keep a constructor
  taking the dependencies for tests.
- Don't put `@disposeMethod` on an implementation registered `as:` an
  interface that lacks that method (the generated code will not compile).
- Environment-specific implementations: `@Environment('production')` etc.;
  `configureDependencies` passes `AppConfig.environment`.
- Only `bootstrap.dart` and pages/app root (to create blocs) read `getIt`.

### 6. Storage

- A `KeyValueStorageFactory` only exists already initialised; it `open`s
  one `KeyValueStorage` per `StorageNamespace` (one Hive box each).
- Namespaces are values of the closed enum `AppStorageNamespace`
  (`lib/infrastructure/storage/`): no typos, no duplicates. Add a value per
  new feature. Optional packages use their own enum, prefixed with the
  package name. Store names are spelled out (not `name`): they name files on
  disk, and renaming an enum value must never orphan user data.
- **Data versioning:** a store's schema version is derived from its
  `migrations` list (`version = migrations.length + 1`). `open` runs pending
  migrations (`migrateStorage`, version kept under the reserved key
  `__schema_version`) and refuses data written by a newer app. Change the
  stored shape by **appending** a migration; never edit a shipped one. Wire
  formats of enums are spelled out too and pinned by tests (see
  `SettingsModel`), so a rename cannot silently change what is on disk.
- Each feature registers its store in `data/<f>_data_module.dart`:

```dart
const String counterStorage = 'counter';

@module
abstract class CounterDataModule {
  @preResolve
  @singleton
  @Named(counterStorage)
  Future<KeyValueStorage> counterKeyValueStorage(KeyValueStorageFactory f) =>
      f.open(AppStorageNamespace.counter);
}
```

- The data source takes `@Named(counterStorage) KeyValueStorage`; it never
  sees Hive.
- Secrets (tokens, credentials) go in `SecureStorage`, never
  `KeyValueStorage`. Web secure storage is not a hardware enclave.

### 7. Configuration and environments

- Build-time values live in `config/<environment>.json`, passed with
  `--dart-define-from-file`. They are compiled into the binary: **never put
  secrets there.** See `config/README.md`.
- `AppConfig.fromEnvironment()` validates them in bootstrap; invalid config
  shows `StartupErrorApp`. Read config by injecting `AppConfig`, never with
  `String.fromEnvironment` elsewhere.
- VS Code launch configs exist for each environment, with and without the
  native flavor (`.vscode/launch.json`).
- **Flavors** (`flavorizr.yaml`, generated by `flutter_flavorizr` with
  `--force`; the result is committed) exist for Android, iOS and macOS and are
  named like `AppEnvironment`: `development`, `staging`, `production`. Pass
  `--flavor <env>` together with `--dart-define-from-file=config/<env>.json`.
  `AppConfig` cross-checks `appFlavor` against `APP_ENV` and reports
  `ConfigFailure.flavorMismatch`. Linux, Windows and web have no flavors.
  Only flavorizr's native steps are enabled; never enable its Dart/IDE steps
  (they would overwrite `main.dart` and launch configs).
- **Release hardening:** build with `fvm dart run tool/build_release.dart
  --target <t> --env <e>`: native flavor, `--obfuscate --split-debug-info`,
  optional Sentry symbol upload. Android release builds need
  `android/key.properties` (gitignored; see the `.example`) and fail loudly
  without it; R8/ProGuard rules are in `android/app/proguard-rules.pro`. iOS is
  built unsigned. Keystores, passwords and tokens never go in `config/*.json`
  or git.

### 8. Startup, errors and observability

`bootstrap.dart` order: bind Flutter → keep the native splash up → global
error handlers (console only;
the crash-reporting SDK captures uncaught errors itself) → path URL strategy
on web → validate `AppConfig` → `configureDependencies` (app info, crash
reporter, storage, ...) → `runApp`. Any failure before `runApp` shows
`StartupErrorApp`. `SplashUntilLoaded` removes the native splash once the
settings, the map, the documents and the favorites are loaded (or failed to),
so the first visible frame already has the user's colours, language and places.

- `AppLogger.error` also sends a report through `CrashReporter`;
  `warning` adds a breadcrumb. Never log tokens, headers, bodies or personal
  data (`LoggingInterceptor` logs method, path and status only).
- Sentry is enabled only when `SENTRY_DSN` is set; otherwise a no-op reporter.
- `AppLifecycle` exposes pause/resume as a stream for features that need it.

### 9. Code generation

| Tool | For |
|------|-----|
| freezed | entities, DTOs, failures, events, states |
| json_serializable | DTO `fromJson`/`toJson` |
| injectable_generator | `di/injection.config.dart` |
| go_router_builder | typed routes |
| retrofit_generator | REST clients |
| gen-l10n | `lib/l10n/gen/` from ARB files |

Generated files are committed; CI fails if they are stale. Keep one watcher
running for the whole workspace:

```bash
fvm dart run build_runner watch --workspace
```

- Restart the watcher after adding a generator package.
- **Stop the watcher before running a one-off `build_runner build`**: running
  both can deadlock.
- `--delete-conflicting-outputs` no longer exists in build_runner 2.16+.
- ARB changes regenerate on `fvm flutter pub get`, or `fvm flutter gen-l10n`.
- Generated files are excluded from analysis, so a compile error in them only
  shows up when tests run.

### 10. Routing: typed routes only

- Each screen gets a `GoRouteData` subclass annotated with `@TypedGoRoute` in
  `features/<f>/presentation/routes/<name>_route.dart`
  (`part '<name>_route.g.dart';`).
- Register the generated `$xxxRoute` getter in `app/app_router.dart`. Don't
  import multiple generated `$appRoutes` lists; they collide.
- Navigate with `const XxxRoute().go(context)` / `.push<void>(context)`. Never
  string paths.
- Unknown locations land on `NotFoundPage`. Web uses path URLs, so the host
  must rewrite unknown paths to `index.html`.

### 11. Theming: no hard-coded styles

- Colours: `context.colorScheme.*` only, which is black, white and grey. The
  one exception is how you get into a place: `context.mapColors`, three sets
  the user picks from (`MapPalette`), checked by
  `test/theme/map_colors_test.dart` (ADR 0018).
- Text: `context.textTheme.*` only.
- **Every other number a widget draws with is a design token** from
  `packages/app_theme` (ADR 0028), read from the theme:
  - `context.spacing` gaps and padding: `xxs` 2, `xs` 4, `sm` 8, `smPlus` 12,
    `md` 16, `lg` 24, `xl` 32
  - `context.radii` corners: `xs`, `sm`, `card`, `sheet`
  - `context.sizes` icons and controls: `iconSm`..`iconXl`, `control`, `row`,
    `avatar`, `textLine`, `titleLine`, `wheel`, `sheetGrip`, `sheetPeek`, ...
  - `context.strokes` lines: `hairline`, `divider`
  - `context.opacities`: `scrim`, `hover`, `placeholder`, `placeholderShine`
  - `context.motion` durations: `sheet`, `shimmer`
  - `context.layout` widths: `readableWidth`, `minPaneWidth`,
    `sheetAsideWidth`
  - `context.mapTokens` Visado's own: the tab bar (`tabBarHeight`,
    `tabIconSize`, `tabLabelSize`, ...), flags (`flag`, `flagSmall`,
    `flagLarge`, `flagHero`), rows (`placeRow`, `rowPadding`, `rowLeading`),
    the document stack (`tuckedCard`, `timeLeftBar`, ...), the
    timeline (`timelineDot`, `statusDot`, `eventDot`, `todayMark`), opacities
    and the fades and scrolls (`fade`, `scrollToPast`, `globeReveal`, ...)

  `test/architecture/design_tokens_test.dart` fails on a number (other than
  0) in `EdgeInsets*`, `BorderRadius*`, `Radius.*`, `SizedBox`, `Size`,
  `BoxConstraints`, `Offset`, `Duration`, `TextStyle`, `BoxShadow`,
  `Divider`, on a design parameter (`size:`, `spacing:`, `height:`,
  `alpha:`, `milliseconds:`, ...) and on a `double` constant or a size-named
  default, in every file that imports a Flutter UI library (app and
  packages). A number next to an operator is fine (`spacing.md * 2`,
  `1 - t`). When no token fits, add one to `app_theme` with a name that says
  what it is for. A number that is not a look (a share of the screen, how far
  a drag goes, a size an SDK requires, a camera distance on the globe) says
  so on its line or the one above:
  `// not-a-token: a share of the screen's height, not a size`.
- The app is dark only: `AppTheme.standard`, and `AppTheme.highContrast` for
  the system's accessibility setting.
- Let Flutter adapt per platform; buttons and segmented controls come from
  the design system (rule 12); keep `VisualDensity.adaptivePlatformDensity`.
- Import `package:material_ui/material_ui.dart`, not the deprecated
  `package:flutter/material.dart`. Some third-party packages still use the
  legacy library, whose types (`ThemeData`, `MaterialLocalizations`, ...) are
  **different classes**: never pass material_ui objects into their APIs
  (e.g. alchemist's `AlchemistConfig.theme`).

### 12. Design system: native Apple look (Liquid Glass)

iOS and macOS must use Apple's real controls (Liquid Glass on iOS 26+ and
macOS 26+, system controls before that). Flutter draws its own pixels, so
this only happens through native views: `cupertino_native_better` renders
them. The web gets the same look drawn by Flutter (native views cannot embed
in a browser); Android gets Material (ADR 0021).

- Screens never import `cupertino_native_better`. They use the adaptive
  widgets in `lib/design_system/`: `AdaptiveIconButton`, `AdaptiveButton`
  (emphasis: `subtle` / `standard` / `prominent` / `destructive`),
  `AdaptiveSegmentedControl<T extends Enum>` and `AdaptivePopUpButton<T>` (a
  menu that shows what is chosen; drawn by Flutter on Apple platforms too,
  because the menu of the native one stays open when the page is tapped). Don't use raw
  `IconButton`/`FilledButton`/`SegmentedButton` in feature code. `pickDate` and
  `confirmDeletion` ask for a date and a confirmation in the platform's way.
- What floats over the map comes from `lib/design_system/glass.dart`, the only
  file that may import `liquid_glass_widgets`. The drawer (`GlassSheet`) and
  `SolidPanel` are opaque. The bar (`GlassTabs`) and round buttons
  (`GlassIconButton`) are Apple's own controls on Apple platforms, so they
  follow Reduce Transparency by themselves; Android and web get a lookalike
  (ADR 0019). The globe is `WorldMap`: `AppleGlobe` on
  Apple platforms, `WebGlobe` with the page in `assets/globe/` elsewhere
  (ADR 0018, 0023). Buttons that lie on the drawer are plain
  `FilledButton`/`TextButton`: a native view would show its edge there.
- Every page is a drawer over the map (ADR 0021). Routes return a
  `DrawerPage`; without a route of its own, use `showDrawer`. `DrawerTitleBar`
  is the large title of a page with the cross, `DrawerHeading` the name of one
  thing with its picture.
  What the map shows follows from the address (`MapScene`).
- Settings and forms are a `GroupedPage` of `GroupedSection`s, like Apple's
  settings (`grouped_list.dart`).
- `UiStyle` (`material` | `apple` | `appleDrawn`) is the single decision point; adaptive
  widgets `switch` over it exhaustively, so a new style cannot be half
  implemented.
- Unrepresentable by construction: icon buttons require a label (tooltip +
  accessibility), icons are `AppIcon`s that carry both a Material glyph and an
  SF Symbol (add new ones to `AppIcons`), and the segmented control is typed
  over an enum, so there are no indices to get wrong.
- To add a native control, wrap it in a new `Adaptive*` widget with a Material
  counterpart and a test for both branches (`test/design_system/`).
- `CNTabBarRouteObserver` is registered on the router: it keeps glass views
  below sheets and dialogs. Don't remove it.
- Deployment targets: iOS 17.0, macOS 14.0 (the globe's minimum). Built
  with the Xcode 26 SDK, the glass renders on 26+; the app is not
  recompiled differently for older systems.
- Native views are not affected by Flutter themes or golden tests: goldens
  render the Material branch (`goldenScreen`), and widget tests select a
  branch with `ThemeData(platform: TargetPlatform.iOS)`. Native controls
  start internal timers, so pump ~1 second after building them.
- In the e2e flow the native views are not reachable by Flutter's
  synthetic taps or semantics finder: call the `CNButton` /
  `CNSegmentedControl` / `CNTabBar` callbacks directly (see `pressButton` and
  `openTab` in `test/e2e/app_flow.dart`).
- Close the drawer with a new native view on it in the simulator before
  relying on it: UIKit's inline calendar hung the app that way.

### 13. Accessibility is a first-class requirement

- Every interactive control has a localized label (tooltip on icon buttons).
- Changing values sit in `Semantics(liveRegion: true, label: ...)`; section
  titles use `Semantics(header: true)`.
- Progress indicators get `semanticsLabel`. Disable, don't hide, impossible
  actions.
- Keyboard support on desktop/web: focus + shortcuts for primary actions.
- Survive 2× text: scrollable bodies, `FittedBox(fit: BoxFit.scaleDown)` for
  big numbers. Use `EdgeInsetsDirectional` when sides matter (RTL).
- Text shown in another language than the UI (e.g. language names) gets
  `Text(locale: ...)` so screen readers pronounce it correctly.
- Every screen's widget tests run the tap-target, labeled-tap-target and
  text-contrast guidelines in the standard and high-contrast themes.

### 14. Internationalization

- Every visible or semantic string is an ARB key in `lib/l10n/arb/app_en.arb`
  with an `@key` description, and exists in every other ARB file.
- Numbers/dates use placeholders with a `format`, never `toString()`.
- Read strings with `context.l10n.key`. App roots use
  `appLocalizationsDelegates`, **not** the generated
  `AppLocalizations.localizationsDelegates` (it still targets the legacy
  Material/Cupertino delegates and breaks non-English locales).
- New locale: add `app_<code>.arb` (including `languageName` written in that
  language), a value to the `AppLanguage` enum (a test fails until both
  exist), and the code to `CFBundleLocalizations` in the iOS and macOS
  `Info.plist`.

### 14b. Widgets use hooks, not `State`

- Widgets that need state or a controller extend `HookWidget`
  (`flutter_hooks`): `useState`, `useEffect`, `useMemoized`,
  `useAnimationController`, `useTextEditingController`, ... A hook is created
  once and disposed with the widget, so there is no `dispose()` to forget, no
  `initState` ordering and no `setState` after dispose.
- No `StatefulWidget`/`State`, and no `AnimationController`,
  `TextEditingController`, `ScrollController`, `FocusNode` or `ValueNotifier`
  created by hand: the footgun test rejects them.
- Subscriptions and listeners go in `useEffect`, returning the cleanup
  (`() => subscription.cancel()`); list every input in the keys.
- Hand-written disposal is only for objects owned by an app-lifetime service
  (not a widget), and then it belongs to that service's `dispose`.

### Footgun checklist (each is enforced by the analyzer or a test)

| Footgun | Prevented by |
|---------|--------------|
| Forgotten `dispose` / leaked controller | hooks; no raw controllers (footgun test) |
| Un-awaited future, lost error | `unawaited_futures`, `discarded_futures` as errors |
| `BuildContext` after `await` | `use_build_context_synchronously` as error |
| Ignored failure | `@useResult` on `Either` methods + `unused_result` as error |
| Crash on bad input | no `!`/`as`/`throw`/`late`; `decodeJson*`; `Either` everywhere |
| `void` hiding a result | `Either<F, Unit>` rule (footgun test) |
| New variant silently ignored | `no_default_cases`, exhaustive `switch` |
| Hard-coded colour, text, route | theme/l10n/typed-route scans (footgun test) |
| Value object changed through a shared list | `IList`/`ISet`/`IMap` scan (`immutable_collections_test.dart`) |
| Hard-coded gap, size, radius, duration | design-token scan (`design_tokens_test.dart`) |
| Wall-clock in logic | injected `now` (footgun test) |
| Concrete class injected | `as: Interface` registration scan (footgun test) |
| Loose dependency (`any`) | pubspec scan (footgun test) |
| Unjustified `ignore` / `coverage:ignore` | repository hygiene scan |
| Untested code | 100% coverage gates |

### 14c. Time, ids and randomness are interfaces

- Never call `DateTime.now()` or `Random(...)`. Take a `Clock`,
  `IdGenerator` (a validated `UniqueId`, a random UUID v4) or `RandomSource`
  (app_core); the app registers the system ones in `TimeModule`. Tests use
  `FakeClock`, `SequentialIdGenerator` and `FixedRandomSource`. A package that
  injects `Clock` goes in `externalPackageModulesAfter`.

### 14d. Logging

- `AppLogger` calls take a message and structured `fields`:
  `logger.warning('Could not save', fields: {'requestId': id})`. Log ids and
  states, not user content.
- The chain is `ScrubbingAppLogger` → `CrashReportingAppLogger` →
  `ConsoleAppLogger` (see `LoggingModule`). Scrubbing is outermost, so the
  console and the crash reporter only ever see redacted text; Sentry's own
  capture is scrubbed in `beforeSend`. Only the console follows the
  `LogPolicy` of the environment; errors always reach the reporter.

### 14e. Sessions, routing and per-user data

- Who is signed in is a `SessionStatus` (app_core). The template registers
  one that is always signed out and an open `AuthRoutePolicy`, so nothing is
  gated. With an auth backend, register `AuthSessionStatus`,
  `AuthServiceTokenRefresher` and `SignOutSessionExpiryListener` (app_auth) and
  a gated policy built from typed routes:
  `AuthRoutePolicy.gated(signInLocation: const SignInRoute().location, ...)`.
  Redirect targets (including a `from` parameter) must be internal locations.
- The router is rebuilt when the signed-in user changes, so screens and blocs
  never outlive the user they were built for. App-wide settings sit above it.
- Every `StorageNamespace` declares a `StorageScope`: `device` data survives
  sign-out, `user` data is erased by `SessionDataCleaner`. Put cached account
  data in a `user` store, preferences in a `device` store.
- A 401 is renewed once, shared by all concurrent requests
  (`TokenRefreshInterceptor`); the refresher must not call the API through the
  same `Dio` unless it marks the request `skipTokenRefresh`.

### 14f. Failure screen

- `bootstrap` installs `ErrorWidget.builder` (`lib/app/error_screen.dart`):
  release builds show a short localized message instead of the grey box. It
  can be built above `Theme` and `Localizations`, so it styles itself and never
  throws. Tests that run `bootstrap` restore `ErrorWidget.builder`.

### 14g. Test coverage beyond line coverage

- **Leak tracking** is on for every widget test (`LeakTesting.enable()` in the
  `flutter_test_config.dart` of the app and of each package with widget
  tests): an undisposed controller or focus node fails the test. The only
  ignored classes are three `ValueNotifier` types owned by
  `cupertino_native_better`, one placeholder `Image` owned by
  `liquid_glass_widgets`, and what Flutter's image cache holds.
- **Goldens** include 2× text and right-to-left scenarios. Look at the PNGs
  after regenerating them.
- **Pseudo-localization** (`test/l10n/pseudo_localization_test.dart`) renders
  the screens with every string accented and 40% longer, at 2× text, in both
  directions: it fails on overflow and on text that is not localized.
  `test/helpers/pseudo_localizations.dart` is generated by
  `fvm dart run tool/pseudo_localizations.dart` after changing the ARB files; a
  test fails when it is stale.

- **Contracts** (`tool/check_contracts.sh`, the `contracts` CI job,
  ADR 0030): small rules in `lib/features/*/domain` carry `/// @ensures`
  lines (`AccessStatus.group` and `isReachable`, `PeriodUnit.approximateDays`)
  and pur checks them for every input. Only `int`, `bool` and same-file enum
  code qualifies, bounds are written as numbers (pur reads no constants or
  `.index` of a named value), and a long clause may wrap only after `&&`.
  Advisory: findings are warnings, the job never fails, and pur's
  build_runner builder is off in `build.yaml`.

### 14h. Repository workflow

- Decisions and the diagrams are in `docs/adr/` and `docs/architecture.md`.
  Record a new decision as a new ADR; supersede, do not rewrite.
- `fvm dart run tool/install_hooks.dart` (once per clone) makes git run
  `.githooks/pre-commit`: staged files must be formatted and the analyzer must
  pass. Tests run in CI. Dependabot (`.github/dependabot.yml`) opens weekly
  update PRs; the Flutter version in `.fvmrc` is bumped by hand.

### 15. Doc comments, imports, analysis

- Lints: `very_good_analysis`, strict analyzer modes, and almost every other
  rule of Dart (`analysis/strict.yaml` names the few that are off, and why).
  `dart analyze --fatal-infos` and `dart run bloc_tools:bloc lint .` must be
  clean.
- Public APIs have `///` docs. Wrap generic types and code in backticks:
  `` `Either<Failure, T>` `` (bare angle brackets are parsed as HTML).
- `package:` imports only. Sort pubspec dependencies alphabetically.
- Justify every `// ignore:` with a comment on the line above.
- `analysis/strict.yaml` is the single analyzer configuration (the app and
  every package include it). It turns the footguns the compiler cannot see
  into errors: unawaited/discarded futures, `BuildContext` across `await`,
  unclosed sinks and subscriptions, dynamic calls, `default` in a `switch`,
  throwing non-errors, ignored `@useResult` values, `print`, relative imports.
  Fix the code instead of weakening it.
- After every change:

```bash
fvm dart format lib test integration_test packages tool
fvm dart fix --apply
fvm dart analyze --fatal-infos
fvm dart run bloc_tools:bloc lint .
fvm flutter test
(cd packages/app_core && fvm dart test)
```

## Offline data

Remote reads fall back to the last good copy when the network fails, via
`fetchWithFallback` (`app_core`): fetch; on success save a copy and return
`Cached.fresh`; on a *temporary* failure (`NetworkFailure.allowsOfflineFallback`:
no connection, timeout, server error, unreadable response) return the saved
copy as `Cached.stale(value, savedAt)` if it is newer than the
`OfflinePolicy` (7 days by default) and decodes; otherwise return the original
failure. Never fall back on `unauthorized`, `forbidden`, rejected requests or
certificate errors: old data must not hide them. Copies live in their own
store (`AppStorageNamespace.offlineCache`, behind `OfflineCache`); a failed
save never breaks a successful fetch.

No feature fetches remote data today. One that does must handle both `Cached`
cases in its UI.

## Testing

| Kind | Tooling | Location |
|------|---------|----------|
| Value objects (examples + properties) | `test`, `dartproptest` (`show Gen, forAll`) | `test/features/<f>/domain/` |
| Use cases | `mocktail` mocks of repository interfaces | `test/features/<f>/application/` |
| Repositories / data sources | `mocktail` mocks of data sources; `FakeStorage` (`package:app_core/testing.dart`, with a failure switch per operation) or a mock for `KeyValueStorage` | `test/features/<f>/data/` |
| Shared implementations | `mocktail` mocks of the library (`Box`, `Hub`, `Connectivity`, ...); a recording `HttpClientAdapter` for Dio | `test/infrastructure/` |
| Blocs | `bloc_test` + mocked use cases | `test/features/<f>/presentation/bloc/` |
| Widgets + a11y + l10n | `MockBloc`, `tester.pumpApp`, guideline matchers | `test/features/<f>/presentation/pages/` |
| Design system (both branches) | `ThemeData(platform: ...)` | `test/design_system/` |
| Goldens | `alchemist` CI goldens via `goldenScreen` (`test/helpers/golden.dart`) | `.../pages/goldens/ci/` |
| App root & routing | blocs mocked in `getIt` | `test/app/` |
| Config | `AppConfig.parse` + every `config/*.json` | `test/config/` |
| E2E, headless | The real app via `bootstrap` in the test VM with `path_provider`/`package_info` stubbed (no window, runs in `flutter test` and CI) | `test/e2e/app_flow_headless_test.dart` |
| E2E, on a device | Same flow (`test/e2e/app_flow.dart`) with real plugins and native controls | `integration_test/app_test.dart` |
| `app_core` | `package:test` | `packages/app_core/test/` |

- Goldens are CI-mode only (text as blocks, identical on every OS). Update
  after intentional UI changes: `fvm flutter test --update-goldens --tags golden`,
  then look at the PNGs before committing.
- The end-to-end flow is defined once (`defineAppFlowTest`) and run two ways:
  headless as part of `fvm flutter test` (no window, no device; the OS
  plugins are stubbed in `test/e2e/headless_platform.dart`), and on a device
  with `fvm flutter test integration_test -d macos` (or a simulator or
  emulator; Linux and Windows have no web view for the globe) for native Liquid Glass controls and real plugins. Both need the
  live `IntegrationTestWidgetsFlutterBinding` (real disk I/O). Real I/O isn't
  awaited by `pumpAndSettle`: use the `pumpUntil`/`pumpUntilFound` helpers;
  use `pumpAndSettle` after navigation. Web integration tests are not
  supported by `flutter test` (they need `flutter drive` and chromedriver).
- Don't `pumpAndSettle` while a progress indicator is visible.
- `dartproptest` exports its own `Some`/`None`; import it with
  `show Gen, forAll` next to fpdart.
- **Coverage is 100% and required** (generated code excluded):
  `fvm flutter test --coverage && fvm dart run tool/check_coverage.dart
  coverage/lcov.info 100 packages/` for the app, and `fvm dart run
  tool/check_packages.dart` for `app_core` and every package. Do not lower the
  bar. The only exception is `// coverage:ignore-start` / `-end` /
  `-line` around code that cannot run in a test VM (native SDK start-up,
  native window and tray calls, platform factories), always with a comment
  above saying why. Prefer making code testable (inject the dependency, split
  the pure part) over ignoring it.

## Tooling

**New feature** (mason brick, see `bricks/feature/README.md`):

```bash
fvm dart pub global run mason_cli:mason make feature --name "note" --package <pubspec name>
```

A post-generation hook wires the feature in (storage namespace with name and
migrations, ARB keys, router); translate the non-English ARB files, build,
then run `fvm dart fix --apply` plus the usual checks. Run mason from the
repository root, and use `fvm dart pub global run ...`: the `mason` shim on
PATH may use an older global Dart.

**Rename the app** (package, bundle/application id, display name on every
platform):

```bash
fvm dart run tool/rename_app.dart --package my_app \
  --bundle-id com.example.myapp --display-name "My App" --dry-run
```

Inputs are validated (the bundle id must satisfy both Android and iOS); every
edit is planned first and nothing changes if any expected location is
missing. Drop `--dry-run` to apply, then update `appTitle` in the ARB files.

**Prune unused optional packages** (`tool/prune_packages.dart`, see the
README): `--keep a,b` or `--remove a,b`, `--dry-run` first. Refuses to remove
a package that is still used. Update the package list above afterwards.

**Native flavors**: `fvm dart run flutter_flavorizr --force` after editing
`flavorizr.yaml` (only native steps are enabled). **Release builds**:
`tool/build_release.dart` (see rule 7).

**App icon**: two passports, drawn in `assets/icon/source/*.svg`. iOS and
macOS build theirs from `assets/icon/AppIcon.icon` (open it with Icon Composer),
which has colours for light, dark, tinted and clear icons. Its layers must have
no strokes: iOS fills them. Android, web and Windows use
`assets/icon/app_icon*.png`; after a change run
`fvm dart run flutter_launcher_icons`.

**Splash screen**: `flutter_native_splash.yaml` (the passports on
black, like the space around the globe). Regenerate with
`fvm dart run flutter_native_splash:create` after changing it.

## Releases (`.github/workflows/release.yml`, `docs/releasing.md`)

A `v<version>` tag runs the whole CI (called as a reusable workflow), a check
that the tag equals the `pubspec.yaml` version, end-to-end tests on an Android
emulator and macOS, signed obfuscated Android and iOS builds, and a GitHub
release. Store uploads only happen from a manual run with "upload" ticked.
Secrets live in GitHub secrets, never in the repo (CI runs gitleaks over the
history); `tool/setup_release.dart` creates the Android upload key and lists the
secrets. Keep the symbol artifacts of every shipped build.

## CI (`.github/workflows/ci.yml`)

- **verify** (every push/PR): stale-codegen check, format, analyze,
  `tool/check_packages.dart` (`app_core` and every package at 100%), app tests
  incl. goldens and headless e2e, 100% coverage gate.
- **contracts** (every push/PR, advisory): pur checks the `@ensures` rules
  in the domain layer; findings are warnings and never fail the run
  (ADR 0030).
- **integration**: an Android emulator (the device run of the flow).
  The headless run is part of **verify**.
- **build** (main only): web, Android (debug APK: a release build needs the
  signing key), Linux, Windows, macOS, iOS (no codesign) with
  `config/production.json` and `--flavor production` where flavors exist.

## Visa data sync (`.github/workflows/visa-data-sync.yml`)

Mondays, and by hand: checks the Wikipedia revision of each passport, rebuilds
a changed one with `tool/data/build_passport.py` and opens a pull request on
`visa-data-sync` (never a push to `main`). A page the converter cannot read
keeps its old data and fails the run. See `tool/data/README.md` and ADR 0026.

## Changing visa rules through MCP (`tool/data/data_mcp.py`)

An MCP server (registered in `.mcp.json`) whose tools read the rules and add
or remove announced changes and conditions. Use it instead of editing
`tool/data/curated/` and `assets/data/passports/` by hand: it checks each call
and writes both files. Run its tests with the other data tests. See ADR 0027.

## References

- [Resocoder DDD course](https://resocoder.com/flutter-firebase-ddd-course-1-domain-driven-design-principles/)
- [Very Good Ventures architecture](https://engineering.verygood.ventures/architecture/)
- [Flutter internationalization](https://docs.flutter.dev/ui/accessibility-and-internationalization/internationalization)
- [Flutter accessibility](https://docs.flutter.dev/ui/accessibility-and-internationalization/accessibility)
