# 22. Only the cross closes a page

Status: accepted. Amends [21](0021-every-page-is-a-drawer-over-the-map.md).

## Context

A swipe down closed a drawer, but it is also how people lower a drawer to see the globe, and how they scroll a list back up. So a country opened from the search went away when you wanted to see it on the map, and lists lowered their drawer instead of scrolling.

## Decision

- A drawer closes by its cross, and by what the system has for going back: Android's back button and Escape. Swipes only change its height; the lowest one leaves the top of the page in sight. A tap on the dimmed map or on the sea does nothing.
- Every drawer has the cross, in the same place. On Apple platforms it is a round button of glass (`DrawerCloseButton`).
- A drag that starts on a list belongs to the list once the list has been scrolled, until the finger is lifted. At the top of a list, and next to it, a drag moves the drawer (`_SheetDrags` in `lib/design_system/glass.dart`; the glass package decides otherwise).
- A drawer over the map hides all drawers below it, not only the one right below.
- A drawer that is higher than the one that opens over it comes down to the top of that one while it opens, and is out of sight only once it is behind it. On the way back it rises from there. It never drops off the bottom of the screen.
- A drawer is no higher than its page. The page says how high it is with `FitsDrawer`, and has to take no more height than it needs (`mainAxisSize: min`, `shrinkWrap`). The searches do not: they would jump with every letter. Of the home drawer Documents and More do, but never below half the screen (`FitsDrawer.atLeast`), so that it does not jump from tab to tab there; Countries gives the drawer its full height back (`fillDrawer`).
- A page that is all in sight at half the screen always floats, also when the drawer before it was pulled up: it has nothing more to show. The drawers still remember that they were up, so the one below comes back as it was.
- A row that opens a page to look at beside the globe first lowers its own drawer to half (`uncoverGlobe`): the rows of More, the plan, the timeline and the friends. The page then opens at half, too. A country does not: it opens as high as the list it was tapped in.
- A control that turns or slides up and down keeps its drags from the drawer with `KeepsDrags`, such as the wheels of a date.

## Consequences

- A new page needs a title with the cross (`DrawerTitleBar` or `DrawerHeading`), or people cannot leave it on an iPhone.
- `_SheetDrags` depends on how `liquid_glass_widgets` listens to scrolling. The group "a drag" in `test/design_system/glass_test.dart` fails if that changes.
