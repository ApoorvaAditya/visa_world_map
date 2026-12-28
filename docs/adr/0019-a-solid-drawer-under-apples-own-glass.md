# 19. A solid drawer under Apple's own glass

Status: accepted. Supersedes the drawer, bar and buttons of [16](0016-liquid-glass-over-the-map-on-every-platform.md).

## Context

The drawer of ADR 16 was drawn as glass. Over a native map that costs a blur of the whole lower half on every frame, and the drawer sometimes stopped following the finger. Long text on glass is also hard to read, and Apple keeps glass for controls. The tabs were a segmented control at the top of the drawer.

People can ask iOS and macOS for less transparency. Flutter does not tell an app about that choice, so glass that Flutter draws ignores it.

## Decision

- The drawer and panels are opaque. Glass is only for controls.
- The tabs are a bar at the bottom of the drawer, an icon with a word below, and search next to them.
- On Apple platforms the bar and the round buttons are Apple's own views (`CNTabBar`, `CNButton`). The system draws their glass, so it follows Reduce Transparency and the like without any code here. Android and web get the drawn lookalike; they have no such setting.
- Settings and forms are grouped lists with a large title, as in Apple's settings.

## Consequences

- Flutter's tests cannot tap or picture the native views. Widget tests call their callbacks, and goldens show the lookalike.
- To check by hand: Settings, Accessibility, Display & Text Size, Reduce Transparency. The bar turns solid.
- Glass grows under a finger, and `cupertino_native_better` cuts its buttons to their size at rest. `Unclipped` paints them in full. For the same reason nothing in a drawer may cover the edge of a button. Hold a button for a second to check.
- `GlassModalSheet` puts its lower end below the screen when it is fully open. `GlassSheet` makes up for that, so that the bar stays in sight. Check this when upgrading.
