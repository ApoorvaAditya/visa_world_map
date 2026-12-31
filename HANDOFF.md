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
- **Parked:** sharing and comparing with friends, passport scanning, and an
  entry/exit log.
- **Dropped:** see-through (glass) drawers. The glass package forces them
  opaque, and real glass loses taps on iPhone. Don't revisit.
- **Map labels:** on iPhone and Mac they follow the app's language after a
  restart (`GlobeLabels.follow`, PR 13).
- **Native controls only where nothing slides:** on iPhone, each native
  control (Liquid Glass button, segmented control) is its own platform
  view. Several of them in a drawer that slides or scrolls cause lag. Page
  drawers therefore draw Apple's controls with Flutter (PR 18). The bottom
  bar and the home panel keep native ones.
- **Timeline and Plan open inside the home panel**, not as a route of their
  own: the scrubber previews a day on the globe and uses the filter over it,
  and a `DrawerKind.page` would cover both.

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

All local checks passed on `71d3400` and `f7d7197`. CI on
`main` had not finished for either when this was written: a new push cancels
the run before it, so look at the newest run, including its iOS and macOS
builds.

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
| 12 | Bottom bar: Countries, Documents, More (Timeline, Plan in More) | Done (main), not seen on a device |
| 13 | Timeline: scrubber pinned under the title; list scrolls to the event before its date | Not started |
| 14 | Colour bar slides between amounts while scrubbing | Not started |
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
  `UiStyleOverride(appleDrawn)` on Apple platforms. In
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

### Ideas for the items not started

Neither has any code on a branch. These are plans, not tested.

- **13 (pinned scrubber, list follows):**
  - *Pinning:* `TimelineScrubber` is now in the scroll view of
    `timeline_tab.dart`, in the sliver of today. Pinned, it stands between the
    title and the list. By adding up its paddings and tokens it is about 205
    px high, and the tab bar covers the lowest 94 px, so at half height on a
    390×844 phone little of the list is left in sight. Check that on a device
    first. On a small phone, a phone on its side or with 2× text it won't
    fit: leave it in the scroll view there. Decide that from the window's
    height and text size, not the panel's current height, or it will jump
    while the panel is dragged. At `peek` the panel is lower than the
    scrubber, so it has to clip instead of overflow.
  - *Following:* the day under the finger is local to the scrubber (`date`),
    and `MapOverlay.preview` only changes when it is let go, so the scrubber
    needs a callback. The target is the last entry *that shows* on or before
    the day (the list is filtered by `view.showsEntry`, the scrubber's dots
    are not), with today's row as a stop. Scroll only when the target changes,
    and jump under Reduce Motion.
  - *Reaching entries:* `upcoming` is a lazy `SliverList.builder`, so entries
    out of sight have no context to scroll to. Build them eagerly like `past`,
    then use keys with `Scrollable.ensureVisible`. The last entry needs room
    below it to reach the top. Test days before and after today: the past has
    negative scroll offsets.
- **14 (sliding colour bar):** `AccessBar` leaves out parts with a count of 0,
  so animating `flex` alone would still make them pop. Animate one weight per
  `AccessStatus.shown` (0 when the part is not there, else count + 3) with a
  `TweenAnimationBuilder`, and let the gap behind a part grow with it. At rest
  the layout should be what it is now, so no golden should change. Zero
  duration under Reduce Motion.

## Known issues and open questions

- **Not checked on a device:** nothing has been run on an iPhone, iPad, Mac
  or simulator. That includes the globe fade (item 3), the real lag gain
  (items 5 and 16), how the drawn controls look next to native ones, the
  wallet stack, and the native bar with three tabs and the native back button
  (item 12). A simulator can show the looks, but not the lag.
- **Lag findings:** in the debug VM, Dart's time from a filter tap to the
  new globe colours is about 36–85 ms. The roughly 1 s delay is the Swift
  side, which paints up to 64 overlay tiles before swapping. On pages,
  the lag came from native platform views moving with the drawer.
- **Repo rename:** GitHub now shows the repo as `ApoorvaAditya/visado`.
  `tool/data/README.md` still says `/path/to/visa_world_map` in the MCP
  config example, and should say `/path/to/visado`.
- **Stale token names:** rule 11 in `AGENTS.md` still names `ringSmall` and
  `ringLarge`, which the wallet commit removed.
- **Merged branches:** these sessions can't delete branches (403), so old
  `claude/*` branches stay until they are deleted by hand, or until the
  repo setting "Automatically delete head branches" is turned on.

## Next step

1. Check that CI on `main` is green, including the iOS and macOS builds.
2. Do item 13, then item 14.
3. Fix the two stale mentions above (`tool/data/README.md`, `AGENTS.md`).
4. Try everything on an iPhone.
