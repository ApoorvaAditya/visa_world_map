# 23. Countries change colour together

Status: accepted. Supersedes the `mapkit_flutter` part of [18](0018-a-real-globe-dark-with-colours-to-choose.md).

## Context

After a tap on a filter the new colours rolled over the globe for more than a second and a half. With the camera far away the colours also looked hazy.

MapKit cannot change the colour of an overlay. An overlay is painted into tiles, tile by tile, and each tile appears when it is ready. `mapkit_flutter` 0.10.2 has one overlay for each polygon, which makes 1708 for the world. A change of colour takes the old overlay away and adds a new one. There is no overlay for many shapes, no way to change a colour in place, and no way to know or prepare what MapKit will ask for. Its picture tiles (`MKTileOverlay`) come from a web address.

Measured on an iPhone 17 Pro simulator with iOS 26.5 and debug builds, for the filter "On arrival":

| | Colours change over | Longest stall |
|---|---|---|
| `mapkit_flutter`, 40 polygons per frame (before) | 1.6 s | 113 ms |
| `mapkit_flutter`, all polygons at once | about 0.1 s | 491 ms |
| `world_globe` | 15 to 35 ms | 41 ms |

These were tried with MapKit directly, and dropped:

- One multi-polygon for each colour: 130 to 170 ms from the first tile to the last. With much coarser borders 33 ms, but coasts were about 5 km off.
- Changing the renderer in place: about 280 ms, tile by tile, and some tiles kept the old colours.
- Adding the new colours invisibly and showing them later: about 350 ms.
- Picture tiles made on the device: 170 to 465 ms, and nearly opaque.

## Decision

- `packages/world_globe` replaces `mapkit_flutter`. It shows the same globe from MapKit, with all land in one overlay. It paints the tiles in sight itself, off the main thread, and then swaps the overlay, so MapKit only copies pictures.
- The map page no longer waits for a drawer to come to rest before it changes colours. That wait was there because of the stalls.
- People cannot zoom out to where MapKit stretches its tiles, because that is the haze. The user allowed this limit. For a country that does not fit, the camera goes farther than that, as far as it needs or as MapKit lets it, with a map larger than the screen, shown smaller, so that it stays sharp. City names are smaller there. What counts is the largest piece of a country (`bounds` in `world.json`), so not all islands of Indonesia are in sight, as before. On an iPhone in landscape MapKit stops before Russia fits.
- `GlobeAim` aims at the middle of a country, not at its label, or half of Russia would be out of sight. Antarctica is shown from its coast, because MapKit does not show the pole from afar.
- Colours are painted as pictures of one pixel (`Ink`). Core Graphics mixes up colours when several threads fill shapes at once.

## Consequences

- About 1000 lines of Swift and Dart are ours to keep. They use only public API of MapKit. A new iOS or macOS may order its tiles differently: colours would then roll again, but still be right. Look at a filter tap after each major version.
- `tool/check_painting.sh` in the package checks the colours. It needs a Mac and is not part of the tests.
- The farthest view is closer than before: the globe is about 1.5 times as wide as an iPhone's screen, it was 1.2 times. The start is closer too, and shows names of cities.
- If `mapkit_flutter` gets one overlay for many shapes that can be painted ahead, go back to it.
- Going to or from such a large country resizes the map, which stopped the app once for about 100 ms on the simulator. Opening a page still takes that long too, but nearly all of it is the page itself.
- On macOS the map is still padded instead of having margins. When this was written, the globe had been built and started there but not yet looked at, and only iOS 26.5 had been tried.
