# 21. Every page is a drawer over the map

Status: accepted. Supersedes the date preview of the timeline, and the large titles and the Material web of [19](0019-a-solid-drawer-under-apples-own-glass.md). How pages close is amended by [22](0022-only-the-cross-closes-a-page.md).

## Context

A country faded in on the home drawer, search replaced the bar, and settings and forms were full pages. The same tap moved the app in three ways. Coming back rebuilt the bar, which then jumped to its tab. The timeline changed the map by itself and needed a banner with a way back.

## Decision

- Every page is a drawer that comes up over the one before it, closes with the same cross or by a swipe down, and leaves what it covers as it was (`DrawerPage`, `DrawerRoute`). A `DrawerKind.map` drawer leaves the globe free to touch; a `DrawerKind.page` drawer dims it.
- That holds for Timeline, Plan, the trip check and the friends too. Until 2026-12-31 Timeline, Plan and the friends slid in from the side over the list of More, in a navigator of its own, while the other rows of that list brought up a drawer: the same tap moved the app in two ways again. Now each has an address (`/timeline`, `/plan`, `/trip`, `/friends`) and a cross. They are `DrawerKind.map` drawers; `DrawerKind.page` is left for searches, settings and forms.
- The timeline shows the day on the map where others have their name. `MapPage.isTimeline` gives it the filter over the globe and the day that it picks.
- What the map shows follows from the address (`MapScene`): `/timeline/<date>` colours it as on that day, `/plan/<issuer>` as if you had that visa, everything else as today. Nothing has to be put back.
- The Apple look is for iOS, macOS and the web; Android is Material. On the web Flutter draws it (`UiStyle.appleDrawn`), because a browser cannot hold Apple's views.
- Dates are picked on Apple's wheels, drawn by Flutter on every Apple platform too. UIKit's inline calendar (`CNDatePicker`) hung the app each time its drawer closed: 3 of 3 tries on iOS 26, with the main thread in the layout of `UICalendarView`.

## Consequences

- A link to a day or a visa opens the map in that state, also on the web.
- The home drawer stays built below the others. In tests, look for texts inside the page (`find.descendant`), or the covered ones are found too.
- Before using a native view on a drawer, close the drawer with it on a real iPhone or the simulator: widget tests do not render it.
