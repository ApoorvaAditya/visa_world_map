# Handoff: Visado, Dec 31 2026

Notes for picking this work up in Claude Code. Read `AGENTS.md` first. It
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
  drawers therefore draw Apple's controls with Flutter (PR 18, not merged
  yet). The bottom bar and the home panel keep native ones.

## Local checks (what CI runs)

```sh
export PATH=/home/user/flutter/bin:$PATH   # Flutter 3.50.4, see .fvmrc
dart run build_runner build --workspace && flutter gen-l10n   # no diff
dart run tool/pseudo_localizations.dart     # after any ARB change
dart format --output=none --set-exit-if-changed lib test integration_test packages tool
dart analyze --fatal-infos
dart run bloc_tools:bloc lint .
dart run tool/check_packages.dart
flutter test --coverage
dart run tool/check_coverage.dart coverage/lcov.info 100 packages/
# after an intended UI change:
flutter test --update-goldens <golden test files>
```

The iOS and macOS builds run in CI only on pushes to `main`, so Swift
changes are first compiled there.

## On main

Earlier work: PRs 7–10, 13 and 16. These cover the weekly Wikipedia data
sync, the status filter, the timeline scrubber, the stacked wallet, the
lag and accessibility pass, the data MCP server (`tool/data/data_mcp.py`),
map labels following the app's language, and the split-flap home count.

Latest: PR 17, `e6f292e`, `feat(home): filter drives the count, filters
follow the drawer`. It covers round-2 items 1, 2, 3, 4 and 16 below.

## Open branches

| Branch | State | What it holds |
| --- | --- | --- |
| `claude/document-form-lag` (PR 18) | Rebased on `e6f292e`. Verify passed, integration was still running. Not merged. | Items 5 and 6. |
| `claude/document-wallet` (`f33d23b`) | On top of `e6f292e`. All local checks pass. No PR. | Items 7–11 and 15. |
| `claude/home-filters` | Merged as PR 17. | Can be deleted. |

PR 18 and the wallet branch don't touch the same files, so they can land
in either order. Each should be rebased onto main first.

## Round-2 fix list (Dec 31)

| # | Item | State |
| --- | --- | --- |
| 1 | Filter changes the split-flap count; the percentage fades | Done (main) |
| 2 | Clear (×) button slides in, not pops | Done (main) |
| 3 | Globe colours fade in when a filter changes, about 1 s lag | Done (main), not seen on a device |
| 4 | Filter row fades out on the right edge | Done (main) |
| 5 | Lag on search, add and edit pages | Done (PR 18), not measured on a device |
| 6 | Visa/permit switch leaves the control empty for a moment | Done (PR 18) |
| 7 | Cards behind go on under the next one, like Apple Wallet | Done (wallet branch) |
| 8 | Front card: country in white caps ("INDIA"), kind small | Done (wallet branch) |
| 9 | No cross in a circle on the expired card | Done (wallet branch) |
| 10 | Bar for time left instead of the ring; icons on cards behind | Done (wallet branch) |
| 11 | Expired cards: icon for the kind, one line "Expired on x" | Done (wallet branch) |
| 12 | Bottom bar: Countries, Documents, More (Timeline, Plan in More) | Not started |
| 13 | Timeline: scrubber pinned under the title; list scrolls to the event before its date | Not started |
| 14 | Colour bar slides between amounts while scrubbing | Not started |
| 15 | Very light shadow on cards that sit under others | Done (wallet branch) |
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

### Ideas for the items not started

- **12:** `home_panel.dart` has `enum _Tab { countries, documents,
  timeline, plan }` feeding `GlassTabs` (native `CNTabBar` on iPhone). One
  way is a More tab that opens a list page (a `DrawerKind.page` route)
  with Timeline and Plan rows. Keep the filter visibility rule from
  `wantsFilter`.
- **13:** the timeline tab is a `Column` with `_Top(_Title)` and
  `TimelineTab`. Move `TimelineScrubber` out of the list, under the title,
  and scroll the list to the last event on or before the scrubbed day.
- **14:** `AccessBar` renders the right amounts at once; animate its
  segment widths (`TweenAnimationBuilder` or implicit animations) with
  zero duration under Reduce Motion.

## Known issues and open questions

- **Not checked on a device:** nothing has been run on an iPhone, iPad or
  Mac. That includes the globe fade (item 3), the real lag gain (items 5
  and 16) and how the drawn controls look next to native ones. All of this
  needs a look on a phone.
- **Lag findings:** in the debug VM, Dart's time from a filter tap to the
  new globe colours is about 36–85 ms. The roughly 1 s delay is the Swift
  side, which paints up to 64 overlay tiles before swapping. On pages,
  the lag came from native platform views moving with the drawer.
- **Repo rename:** GitHub now shows the repo as `ApoorvaAditya/visado`.
  `tool/data/README.md` still says `/path/to/visa_world_map` in the MCP
  config example, and should say `/path/to/visado`.
- **Merged branches:** these sessions can't delete branches (403), so old
  `claude/*` branches stay until they are deleted by hand, or until the
  repo setting "Automatically delete head branches" is turned on.

## Next step

Rebase PR 18 onto main and merge it once green. Then rebase
`claude/document-wallet` onto main and push it, watching main's CI
(including the iOS and macOS build). Then do items 12, 13 and 14, and try
everything on an iPhone.
