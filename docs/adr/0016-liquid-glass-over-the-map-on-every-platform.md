# 16. Liquid Glass over the map on every platform

Status: accepted. Amends [10](0010-an-adaptive-design-system-native-apple-look.md). Superseded in part by [18](0018-a-real-globe-dark-with-colours-to-choose.md) (the map) and [19](0019-a-solid-drawer-under-apples-own-glass.md) (drawer, bar and buttons).

## Context

The map fills the window and everything else floats over it. The app should look the same on iOS, Android, web and macOS. Native Apple controls (ADR 10) exist only on two of them, and a native view on the pull-up sheet shows a visible edge.

## Decision

What floats over the map (sheet, side panel, round buttons, tabs, banner) is drawn with `liquid_glass_widgets`, wrapped in `lib/design_system/glass.dart`. Only that file imports the package; a test checks it. Buttons that lie on glass are plain Material buttons. Full-screen pages (settings, document form) keep the adaptive controls of ADR 10.

The full effect runs on iOS and macOS; Android and web use the cheaper one. Glass is tinted with the surface colour, so text on it meets contrast guidelines whatever the map shows below.

The map itself is `flutter_map` with polygons and no tiles, so it works offline. The colours of `MapColors` were searched for by computer: any two of them must differ for normal, red-blind and green-blind vision, because any two countries can be neighbours. `test/theme/map_colors_test.dart` repeats that check. Lists always say in words what the map says in colour.

## Consequences

The package's sheet pulls itself up on focus and has an English-only handle, so the wrapper replaces both. Check these when upgrading. A new floating control needs a wrapper in `glass.dart`.
