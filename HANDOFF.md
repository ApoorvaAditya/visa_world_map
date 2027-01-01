# Handoff: Visado, Dec 31 2026

Notes for whoever picks this work up next. Read `AGENTS.md` first. It
has the repo's rules: hooks only, freezed, no `!`/`as`/`throw`/`late` in
`lib`, every string in the ARB files, design tokens with
`// not-a-token:` reasons, 100% coverage, alchemist CI goldens.

## Goal

Visado is Apoorva's personal Flutter app. It shows a globe coloured by
where your passports, visas and residence permits let you go, plus a
document wallet, a timeline of how access changes, and a plan of which
visa opens the most. iPhone and Mac are the main targets. Web uses the
Flutter-drawn Apple look, and Android, Windows and Linux use Material.

## Decisions

- **Workflow:** work directly on `main` (Apoorva, Dec 31: "this is just a
  personal app rn"). Before each push, run the local checks below. After
  it, watch CI on main. If a PR is used, squash-merge it with a
  conventional-commit title, after rebasing onto main.
- **No review step:** Apoorva reviews the app at the end, not each change.
- **Parked:** passport scanning and an entry/exit log.
- **Open:** see-through (glass) drawers. Apoorva likes them, but wants to
  judge their speed first. They live on a branch of their own that must not
  be merged without a clear yes, see round 7.
- **Map labels:** on iPhone and Mac they follow the app's language after a
  restart (`GlobeLabels.follow`, PR 13).
- **Native controls only where nothing slides:** on iPhone, each native
  control (Liquid Glass button, segmented control) is its own platform
  view. Several of them in a drawer that slides or scrolls cause lag. Page
  drawers therefore draw Apple's controls with Flutter (PR 18). The bottom
  bar and the home panel keep native ones.
- **Every page is a drawer from the bottom** (ADR 0021): also Timeline, Plan,
  the friends and the trip check, each with an address and a cross. Nothing
  slides in from the side any more.

- **Contracts (Dec 31):** pur 0.20.0 checks `@ensures` rules on
  `AccessStatus` and `PeriodUnit` in the `contracts` CI job. Advisory: it
  only warns and never fails (ADR 0030, `tool/check_contracts.sh`).

## Local checks (what CI runs)

```sh
# Flutter 3.50.4, see .fvmrc. With FVM, put `fvm` before each command.
dart run build_runner build --workspace && flutter gen-l10n   # no diff
dart run tool/pseudo_localizations.dart     # after any ARB change
dart format lib packages test/helpers       # both generators leave theirs unformatted
dart format --output=none --set-exit-if-changed lib test integration_test packages tool
dart analyze --fatal-infos
dart run bloc_tools:bloc lint .
dart run tool/check_packages.dart
flutter test --coverage
dart run tool/check_coverage.dart coverage/lcov.info 100 packages/
# after an intended UI change:
flutter test --update-goldens <golden test files>
```

On a Mac, `--update-goldens` also rewrites `panel_countries.png` and
`panel_documents.png` when nothing about them changed. The committed ones
still pass there, so restore them unless you meant to change them.

The iOS and macOS builds run in CI only on pushes to `main`, so Swift
changes are first compiled there.

## On main

Earlier work: PRs 7–10, 13 and 16. These cover the weekly Wikipedia data
sync, the status filter, the timeline scrubber, the stacked wallet, the
lag and accessibility pass, the data MCP server (`tool/data/data_mcp.py`),
map labels following the app's language, and the split-flap home count.

Then, for the round-2 list below:

| Commit | What it holds |
| --- | --- |
| `e6f292e` (PR 17) | Items 1, 2, 3, 4 and 16 |
| `0b12b37` (PR 18) | Items 5 and 6 |
| `71d3400` | Items 7–11 and 15, from `claude/document-wallet` |
| `f7d7197` | Item 12 |
| `cf6398a` | Item 14 |
| the commit after it | Item 13 |

A new push cancels the CI run before it, so look at the newest run,
including its iOS and macOS builds.

## Open branches

None hold unmerged work from this list. `claude/document-form-lag`,
`claude/document-wallet` and `claude/home-filters` are all on `main` (squashed
or cherry-picked, so git does not show them as merged) and can be deleted.

## Round-2 fix list (Dec 31)

| # | Item | State |
| --- | --- | --- |
| 1 | Filter changes the split-flap count; the percentage fades | Done (main) |
| 2 | Clear (×) button slides in, not pops | Done (main) |
| 3 | Globe colours fade in when a filter changes, about 1 s lag | Done (main), not seen on a device |
| 4 | Filter row fades out on the right edge | Done (main) |
| 5 | Lag on search, add and edit pages | Done (main), not measured on a device |
| 6 | Visa/permit switch leaves the control empty for a moment | Done (main) |
| 7 | Cards behind go on under the next one, like Apple Wallet | Done (main) |
| 8 | Front card: country in white caps ("INDIA"), kind small | Done (main) |
| 9 | No cross in a circle on the expired card | Done (main) |
| 10 | Bar for time left instead of the ring; icons on cards behind | Done (main) |
| 11 | Expired cards: icon for the kind, one line "Expired on x" | Done (main) |
| 12 | Bottom bar: Countries, Documents, More (Timeline, Plan in More) | Done (main) |
| 13 | Timeline: scrubber pinned under the title; list scrolls to the event before its date | Done (main) |
| 14 | Colour bar slides between amounts while scrubbing | Done (main) |
| 15 | Very light shadow on cards that sit under others | Done (main) |
| 16 | Filters follow the drawer up and are gone before the top | Done (main) |

### How the done items work

- **1:** `MapView.shownCount` and `shownShare` feed `_Headline` in
  `home_panel.dart`. The words fade through `_Fading`, and `FlapNumber`
  flips the count. The strings are `headlineFiltered` and
  `headlineFilteredCaption`.
- **2 and 4:** `status_filter.dart` has `_SlideIn` (SizeTransition, then
  Slide, then Fade) and `_EdgeFade` (a ShaderMask on whichever edge has
  more past it). The tokens are `mapTokens.slide` and `edgeFade`.
- **3:** in `GlobeView.swift`, `fadeOut()` lays a snapshot of the map over
  it, swaps the overlay, and fades the snapshot out over 0.25 s. It is
  skipped with Reduce Motion and dropped as soon as the map moves.
  `TileLog.around(... within: visibleMapRect)` prepares only tiles near
  the view (with a 50% margin) before showing them. iOS only; the macOS
  globe just swaps.
- **16:** `GlassSheet` writes its live top into `DrawerHeights.top`.
  `_FloatingFilter` in `map_page.dart` sits on it and fades out over the
  first 60% of the rise (`_goneAt`).
- **5 and 6:** `_DrawnControls` in `glass.dart` wraps page drawers in
  `UiStyleOverride(appleDrawn)` on Apple platforms, except for the round
  buttons at the top (`UiStyleOverride.buttons`). In
  `document_form_page.dart`, `_Smoothly` (AnimatedSize plus
  AnimatedSwitcher) handles the kind-dependent row.
- **7–11 and 15:** in `documents_tab.dart`, peeks are `_Face(isTucked:
  true)` with square bottoms, tucked by `tuckedCard + roundedCard`.
  `isOverAnother` adds an upward `BoxShadow`. `_TimeLeftBar` replaces
  `_Ring`. The ring tokens were renamed to `stackShadowBlur`,
  `stackShadowLift`, `stackShadowOpacity`, `timeLeftBar` and
  `timeLeftTrackOpacity`. `documentEnded` was removed from the ARBs.
- **12:** in `home_panel.dart`, `_Section` is what the panel shows and
  `_Tab` the bar's three tabs; `_Section.tab` and `_Tab.first` link them.
  `more_tab.dart` is the list. `PopScope` and the `backToMore` button go back
  to it, and so does another tap on More. In tests, `tester.openSection(...)`
  (`test/helpers/map_app.dart`) opens a tab or a row of More by its name.
  Apoorva picked the filled grid as its icon and kept the label "More"; Plan
  has no line under its title, because the list of More says it.

- **13:** in `timeline_tab.dart`, `_pinsScrubber` decides from the window's
  height and the text size, not the panel's current height, whether
  `TimelineScrubber` stays above the list; on a small phone, on its side or
  with large text it stays in the scroll view (and the back button above it).
  The scrubber calls `onMoved`
  with every day under the finger, and `follow` brings the last entry shown on
  or before it to the top, with today as a stop. It scrolls only when that
  entry changes, and jumps with Reduce Motion. The list is not lazy, because
  `Scrollable.ensureVisible` needs every row built. Its card
  went in round 4.
- **14:** `access_bar.dart` animates one weight per `AccessStatus.shown` with a
  `TweenAnimationBuilder`, so a part that comes or goes grows or shrinks. At
  rest it looks as before.

## Round 3 (Dec 31)

Done, from Apoorva's list after trying the app on the iPhone:

- **Lag:** measured in a profile build on an iPhone 15 Pro Max (120 Hz). Three
  causes, none of them Dart: a drawer behind a page was still painted
  (`DrawerRoute._isHidden`), iOS cut native controls on the sheet to its round
  corners with a mask that it draws anew every frame (`FloatsOverSheet` keeps
  the bottom bar off the sheet), and the shadows of the document stack (gone).
  The date wheels were never slow by themselves. Very fast scrubbing on the
  timeline still drops about 1 frame in 20.
- **Bottom bar:** iOS 26 sizes the glass by its titles and has no setting for
  the width. `GlassTabs._spaceFor` puts no-break spaces around the titles until
  the glass fills the room, and stops before iOS would cut them off. Checked on
  iOS 26.5 and 27.2; look again after a new iOS.
- **Timeline:** `_useKeptPlace` keeps the rows in sight where they are when the
  filter changes. While a finger scrubs, the globe is coloured at once (see
  round 5).
- **Departures board:** `_Flips` holds what each tile flips through. A new
  number goes on from the flap that is falling.

## Round 4 (Dec 31)

- **Drawer lag:** the filter pills over the globe were built again at every
  frame of every drawer on the home panel, also where they do not show: about
  21,000 widget builds for one move up and down, now about 4,000. The pills are
  built apart from what moves them (`_FloatsOnDrawer` in `map_page.dart`).
  Counted in the simulator; **not yet measured on the iPhone**.
- **Opening a country:** `GlobeView.fadeOut` laid a still picture of the old
  globe over the flying camera. It now fades only while the map stands still.
- **Departures board:** ticks with `SystemSound`, once per landing. iOS plays it
  as a system sound (1157), which follows the silent switch. Apps cannot see a
  Focus such as Do Not Disturb without the Communication Notifications
  entitlement and the user's permission, so a Focus does not silence it.
- **Timeline, calmer (Apoorva picked design A of three):** the day stands where
  the title was, over the colour bar and a bare slider (Apoorva wanted the bar
  back). The counts are gone, because the filter over the globe counts live. The
  number of places is still said to a screen reader. Timeline shows no name of its own;
  the name is in the route for a screen reader.
- **Timeline, all its days:** the slider reaches from the first event to the
  last, no longer three years either way, and marks every event, also those that
  change no place, such as the end of the last passport. It jumps to an event
  within 1.5% of its length. Days on which a passport begins or ends pass every
  filter. While you have a valid passport, documents that outlast it are listed
  to their end, too.

To measure on a phone, build a `--profile` app and install it with
`devicectl device install app`. Never use `flutter test` or `flutter drive`
there: they uninstall the app afterwards, with the documents in it.

## Round 5 (Dec 31)

- **Apple's glass buttons are back on drawers.** The buttons were not what made
  drawers lag. `cupertino_native_better` lays empty native views, about ten
  times as wide as the screen, under each control on a drawer (`CNSliceBridge`),
  and iOS masked four of them anew at every frame. `Unclipped` leaves them out:
  they guard what a drawer paints where no native view lies below, and here the
  globe lies below everything. Main-thread samples of masking while the country
  drawer moves, in the simulator: 97 with them, 31 to 55 in two runs without,
  48 with buttons drawn by Flutter. Look at the drawers again after an upgrade
  of the package.
- **The globe follows the scrubber live.** `map_page.dart` sends the colours only
  when a place changed, and `GlobeView.fadeOut` keeps one fading picture while
  they change again. About 30 ms from the finger to the globe in the simulator.
- **Board sound:** the speaker of an iPhone sleeps after half a second without
  sound, and the first ticks then came 0.2 s late (measured on an iPhone 15 Pro
  Max). `TickSound.wake` plays silence when a flip starts. iOS cannot be told to
  stop a system sound, so `AppDelegate.swift` lets at most two ticks wait: more
  were still heard after leaving the page. The simulator does not pile them up.
- **Document cards:** the front card no longer says "Passport" above the
  country; the icon does, and a screen reader still hears it. On the
  cards behind, `WholeWords` makes a name smaller rather than break a word.
- **Rules for five more passports:** Algeria, Australia, Canada, Switzerland and
  the United States. See "Choices made" in `tool/data/README.md`.

## Round 6 (Dec 31)

- **Plan** has its title back, next to the way back. Timeline has none: the day
  stands there. A tap on that day opens the calendar.
- **Transit visas** are a document type of their own, not an `EntryDocument`,
  so by their type they open nothing. The form offers them under "Entries".
- **Favorites:** a star on the page of a country, and the favorite ones first
  on the Countries tab. In a store of their own (`favorites` feature), shared
  with the demo.
- **Demo mode** (More): other documents in memory only, see ADR 31. It starts
  empty, can copy the saved documents, and ends with the app.
- **Check a trip** (page of a country): see ADR 33. Nothing is saved.
- **Reminders** (Settings, off at first): see ADR 32.
- Apoorva on the iPhone, about round 5: the sound of the board is good now.

## Round 7 (Dec 31)

- **Compare with friends** (More): any number of friends, first of all where
  everyone can go easily. Documents go over as a text code, without accounts,
  see ADR 34. Not tried on a device: the share sheet and pasting.
- **Filters on the comparison** (`GroupFilter`): the same buttons as on the
  home map, for the globe and the list, with a selection of their own.
- **The comparison starts like the home page** (`PlacesHeadline`, `AccessBar`):
  the number on tiles, which follows the filters, and the bar. Who is compared
  stands over the globe.
  The names and the filters fade in and out.
- **Check a trip** is in More as well (`/trip`), where the page asks for the
  country.
- **The drawers of More and Documents stop at their last row** (`FitsDrawer` in
  `HomePanel`), but not below half the screen.
- **The share next to the count** is at least 1% for any place at all, and 100%
  only for all of them.
- **The scrubber always brings its event to the top**, also after the list was
  moved by "earlier events" and no event was passed.
- **The trip check raises its drawer for the answer**, which comes below the
  questions.
- **The splash stays until everything is loaded** (`SplashUntilLoaded`), so
  there is no spinner at the start.
- **Drawers move by their own height.** They moved by that of the screen, so a
  low one was out of sight after 70 of 420 ms and seemed to vanish. They also
  leave with a softer start. A high drawer slides away when a lower one comes.
- **Opening a country or document is faster.** On the iPhone, `pastAccess`
  took 24 of the 32 ms of the first frame, because it worked out all countries
  for every past day. Use `MapView.placeLater` for one country. What a visa
  adds is worked out once for the page, the globe and the banner.
  The globe flies and is painted on the thread that also moves Apple's
  controls. It now waits until the drawer has come or gone (`_OnceSettled`):
  12 late frames became 5 on opening, and 11 became 2 on closing. The filter
  and the scrubber do not wait.
- **Glass drawers** are a study on the local branch `design/glass-drawers`:
  no tests, nothing for Android and the web. Do not merge without a yes.

## Known issues and open questions

- **Not checked anywhere:** an iPad, a Mac, and Reduce Motion on a device.
- **Not checked on the iPhone:** the drawers since round 4, and round 6.
- **Lag findings:** in the debug VM, Dart's time from a filter tap to the
  new globe colours is about 36–85 ms. The roughly 1 s delay is the Swift
  side, which paints up to 64 overlay tiles before swapping. On pages,
  the lag came from native platform views moving with the drawer.
- **Merged branches:** these sessions can't delete branches (403), so old
  `claude/*` branches stay until they are deleted by hand, or until the
  repo setting "Automatically delete head branches" is turned on.

## Next step

1. Check that CI on `main` is green, including the iOS and macOS builds.
2. Try everything on an iPhone, starting with what is not checked above.
