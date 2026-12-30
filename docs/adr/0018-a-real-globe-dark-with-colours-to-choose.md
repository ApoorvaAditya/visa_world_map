# 18. A real globe, dark, with colours to choose

Status: accepted. Supersedes the map part of [16](0016-liquid-glass-over-the-map-on-every-platform.md). [23](0023-countries-change-colour-together.md) supersedes `mapkit_flutter`.

## Context

The flat map of ADR 16 looked like a chart with overlays. The app should show the globe people know from Apple Maps. Apple's globe exists only on Apple's systems, and no Flutter package draws a similar one on Android and web with shapes that can be tapped. Red and green are also the colours many people expect for "hard" and "easy", and the ones colour-blind people mix up.

## Decision

- `WorldMap` shows `AppleGlobe` where `UiStyle` is `apple`: MapKit's realistic globe through `mapkit_flutter`. Everywhere else it shows `WebGlobe`: a page in `assets/globe/` with MapLibre GL JS and NASA's Black Marble, in a web view or, on web, in a frame. Everything the page needs is in the app, so it works offline. Both draw our own shapes from `assets/map/world.json`.
- `WorldMap` decides where to look (`GlobeAim`); the two globes only obey. The page and the app talk in JSON messages. A tap comes back as a position, and `placeAt` finds the place, so both globes follow one rule.
- Only `apple_globe.dart` and `globe_frame_*.dart` import the packages; a test checks it. `mapkit_flutter` is pinned to one version because it is young.
- The app is dark only. Space is black, and a globe at night has no light version.
- Only `MapColors` have a hue. There are three sets, chosen in the settings (`MapPalette`): green to red (the default), green to blue, and colour-blind friendly. `test/theme/map_colors_test.dart` lays each colour over night, forest and desert ground and measures how far apart any two look. The colour-blind set passes for red-, green- and blue-blind people. The green to red set is only held to normal vision. The other two have one colour less: what is closed stays dark there, like a place without data, and the lists say which it is. Embassy visas have a colour in every set, because they are most of the map.
- Lists always say in words what the globe says in colour.

## Consequences

- Minimum versions are now iOS 17 and macOS 14.
- Apple's globe loads its pictures from the network. Offline, our shapes and lists still work.
- The app is larger by the page, its library and the night picture.
- On macOS `mapkit_flutter` cannot set layout margins, so the map is padded instead. Check this when upgrading.
- A new colour set needs a value in `MapPalette`, a stored spelling in `SettingsModel`, a name in the ARB files and a row in the colour test.
