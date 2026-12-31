# Visado

A world map of where your passports, visas and residence permits let you go,
and what changes when one of them expires. Data ships with the app; today only
the Indian passport has any.

Built from the Flutter template: Domain-Driven Design and Clean Architecture,
with one goal: **invalid states are unrepresentable**.

[`AGENTS.md`](AGENTS.md) is the full rulebook (it is also the brief for AI
coding agents). This page is the quick start.

## What is in the box

| Area | What you get |
|------|--------------|
| Architecture | DDD layers per feature (domain, application, data, presentation), `Either`/`Option` errors, validated value objects, freezed unions, exhaustive `switch`es |
| State, routing, DI | bloc, `flutter_hooks` (no hand-disposed controllers), `go_router` with typed routes (`go_router_builder`), `get_it` + `injectable` |
| Network | `dio` + `retrofit`, `guardNetwork` mapping every failure to a value, connectivity, auth-token interface |
| Storage | Hive (`hive_ce`) behind interfaces, one versioned store per feature with migrations; secrets in secure storage |
| Config | `config/<env>.json` validated at startup, native flavors (Android, iOS, macOS) |
| Observability | Logger, Sentry (off unless a DSN is set), obfuscated release builds with symbol upload |
| UI | Dark theme with high contrast, Apple's globe on iOS and macOS and a similar one elsewhere, **Liquid Glass** over the map, every page a drawer, Apple's look on iOS, macOS and web and Material on Android, accessibility and i18n (en, es, country names included) as first-class rules |
| Features | `visa_map` (map, countries, timeline, plan, trip check), `travel_documents` (passports, visas, permits, demo mode), `favorites`, `friends` (compare where you can go), `reminders`, `places` (names, flags), `settings` (map colours, language) |
| Tests | Unit, bloc, widget, accessibility, goldens, headless end-to-end; **100% line coverage enforced** |
| Tooling | Mason brick for new features, app rename script, release build script, flavor and icon generators |

## Getting started

The toolchain is pinned with [FVM](https://fvm.app) (`.fvmrc`). Always go
through it.

```bash
fvm use          # installs it and links .fvm, which the editor needs too
fvm flutter pub get
fvm dart run build_runner build --workspace    # generated files are committed too
fvm flutter run --dart-define-from-file=config/development.json
```

Pick an environment with `--dart-define-from-file=config/<env>.json` and, on
Android, iOS and macOS, the matching native flavor:

```bash
fvm flutter run --flavor development --dart-define-from-file=config/development.json
```

The flavor and `APP_ENV` must agree, otherwise the app shows the startup
error screen instead of running misconfigured. VS Code launch configs exist
for every combination. Build-time config is **not secret**: see
[`config/README.md`](config/README.md).

Keep one watcher running while you work (stop it before a one-off build):

```bash
fvm dart run build_runner watch --workspace
```

## Add a passport

Visa rules are data: one file per passport, no code. Convert its Wikipedia
page once, write its exceptions by hand, and add it to
`assets/data/passports/index.json` and its page's title to
`tool/data/sources.json`. [`tool/data/README.md`](tool/data/README.md)
has the steps. A [weekly workflow](.github/workflows/visa-data-sync.yml) then
opens a pull request whenever the page changes. Before publishing the app in India, look at the borders again:
they are Natural Earth's neutral default.

## Add a feature

```bash
fvm dart pub global run mason_cli:mason make feature --name "note" --package visa_world_map
```

The brick generates a complete, tested feature and wires it in (storage
namespace, ARB keys, route). See [`bricks/feature/README.md`](bricks/feature/README.md).

## Optional packages

Everything the app does not always need is a workspace package the app opts
into. Each has its own README with native setup.

| Package | Purpose |
|---------|---------|
| [`app_url`](packages/app_url) | Open web links, email composer and dialer safely |
| [`app_responsive`](packages/app_responsive) | Window size classes, fold-aware two-pane, adaptive navigation |

[`packages/world_globe`](packages/world_globe) is Apple's globe with coloured
land, and `packages/app_core` is the shared kernel (neither is optional). To opt in: add the
path dependency to `pubspec.yaml`, list the package's module in
`lib/di/injection.dart`, and regenerate. Vendor backends for analytics and
feature flags are deliberately not bundled: you choose them per app.

## Architecture and decisions

[`docs/architecture.md`](docs/architecture.md) has the diagrams (layers, error
flow, packages, startup, requests, sessions) and
[`docs/adr/`](docs/adr/README.md) records why each choice was made.
[`docs/ideas.md`](docs/ideas.md) lists what could come later.

## Optional git hook

`fvm dart run tool/install_hooks.dart` makes git check formatting and the
analyzer before every commit in your clone (`git config --unset core.hooksPath`
turns it off). CI runs the same checks plus the tests.

## Quality gates

```bash
fvm dart format lib test integration_test packages tool
fvm dart fix --apply
fvm dart analyze --fatal-infos
fvm dart run bloc_tools:bloc lint .
fvm dart run tool/check_packages.dart          # app_core and every package, 100% each
fvm flutter test --coverage
fvm dart run tool/check_coverage.dart coverage/lcov.info 100 packages/
```

Coverage is required to be 100% for hand-written code. Anything excluded
(`// coverage:ignore-*`) carries a comment saying why, and is limited to
native calls that only run on a real device or desktop. CI runs all of this
plus a stale-codegen check, a headless end-to-end run and release builds for
every platform ([`ci.yml`](.github/workflows/ci.yml)).

Goldens are CI-mode (identical on every OS); after an intentional UI change:

```bash
fvm flutter test --update-goldens --tags golden
```

## Releasing

Push a version tag (`git tag v1.2.3 && git push origin v1.2.3`) and the
[release workflow](.github/workflows/release.yml) runs every check (secret
scan, tests, 100% coverage, end-to-end on Android and macOS), builds
signed obfuscated Android and iOS releases and attaches them to a GitHub
release; uploading to the stores is a separate, manual step. One-time setup
(signing keys, secrets): [`docs/releasing.md`](docs/releasing.md) and
`fvm dart run tool/setup_release.dart`.

To build one locally:

```bash
fvm dart run tool/build_release.dart --target appbundle --env production
```

It builds with the native flavor, the environment's config, `--obfuscate`
and `--split-debug-info`, and uploads symbols to Sentry when
`SENTRY_AUTH_TOKEN`, `SENTRY_ORG` and `SENTRY_PROJECT` are set. Android
release builds refuse to run without `android/key.properties`
(see `android/key.properties.example`); iOS is built unsigned and signed in
Xcode or CI. Secrets (keystore, passwords, tokens) never go in `config/*.json`
or git.

## Stored data versioning

Each store has a schema version, derived from its list of migrations in
`AppStorageNamespace`. Opening a store runs pending migrations; a store
written by a newer app version is refused instead of corrupted. To change a
feature's stored shape, append a migration (never edit a shipped one). Wire
strings (enum names on disk) are spelled out and pinned by tests.

## Platform notes

- iOS and macOS use native Liquid Glass views, which Flutter's test tools
  cannot tap: unit and golden tests exercise the Material branch, and the
  device integration test (`fvm flutter test integration_test -d macos`)
  covers the native one.
- Android builds were not verified in this repository's development
  environment (no matching SDK): CI builds a debug APK to catch breakage.
- Web uses path URLs: rewrite unknown paths to `index.html` on your host.

## References

- [Resocoder DDD course](https://resocoder.com/flutter-firebase-ddd-course-1-domain-driven-design-principles/)
- [Very Good Ventures architecture](https://engineering.verygood.ventures/architecture/)
