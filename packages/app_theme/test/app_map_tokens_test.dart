import 'package:app_theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const a = AppMapTokens.regular;
  const b = AppMapTokens(
    tabBarHeight: 188,
    tabIconSize: 42,
    tabLabelSize: 20,
    tabIndicatorOpacity: 0.32,
    glassTintOpacity: 1.6,
    dialogScrimOpacity: 1.7,
    compactControl: 88,
    flag: 56,
    flagLarge: 64,
    aboveCapitals: 12,
    paletteBarHeight: 20,
    bestWayText: 44,
    scrollToField: Duration(seconds: 9),
    fade: Duration(seconds: 9),
    topShadeOpacity: 1.4,
    accessBarHeight: 16,
    filteredOutOpacity: 0.5,
    emptyPartOpacity: 0.36,
    placeRow: 128,
    rowPadding: 20,
    flagSmall: 48,
    flagHero: 80,
    tuckedCard: 36,
    capsTracking: 1.2,
    headlineCapsTracking: 1,
    roundedCard: 48,
    documentElevation: 4,
    stackShadowBlur: 24,
    stackShadowLift: 8,
    timeLeftBar: 8,
    stackShadowOpacity: 0.24,
    timeLeftTrackOpacity: 0.3,
    factCardRadius: 44,
    tintOpacity: 0.4,
    fillOpacity: 0.14,
    dividerOpacity: 0.3,
    factPadding: 28,
    bannerPadding: 36,
    countColumn: 112,
    glassEdgeOpacity: 0.28,
    searchPadding: 22,
    searchPaddingMaterial: 26,
    searchIconInset: 28,
    boldStroke: 4,
    statusDot: 20,
    tightGap: 12,
    inlineIcon: 28,
    smallIcon: 32,
    rowLeading: 84,
    scrubberHeight: 104,
    eventDot: 12,
    todayMark: 28,
    scrollToPast: Duration(seconds: 9),
    timelineDot: 28,
    badgePadding: 20,
    badgeIcon: 26,
    globeReveal: Duration(seconds: 9),
    slide: Duration(seconds: 8),
    edgeFade: 64,
  );

  test('copyWith keeps what is not given and replaces what is', () {
    final same = a.copyWith();
    final changed = a.copyWith(
      tabBarHeight: b.tabBarHeight,
      tabIconSize: b.tabIconSize,
      tabLabelSize: b.tabLabelSize,
      tabIndicatorOpacity: b.tabIndicatorOpacity,
      glassTintOpacity: b.glassTintOpacity,
      dialogScrimOpacity: b.dialogScrimOpacity,
      compactControl: b.compactControl,
      flag: b.flag,
      flagLarge: b.flagLarge,
      aboveCapitals: b.aboveCapitals,
      paletteBarHeight: b.paletteBarHeight,
      bestWayText: b.bestWayText,
      scrollToField: b.scrollToField,
      fade: b.fade,
      topShadeOpacity: b.topShadeOpacity,
      accessBarHeight: b.accessBarHeight,
      filteredOutOpacity: b.filteredOutOpacity,
      emptyPartOpacity: b.emptyPartOpacity,
      placeRow: b.placeRow,
      rowPadding: b.rowPadding,
      flagSmall: b.flagSmall,
      flagHero: b.flagHero,
      tuckedCard: b.tuckedCard,
      capsTracking: b.capsTracking,
      headlineCapsTracking: b.headlineCapsTracking,
      roundedCard: b.roundedCard,
      documentElevation: b.documentElevation,
      stackShadowBlur: b.stackShadowBlur,
      stackShadowLift: b.stackShadowLift,
      timeLeftBar: b.timeLeftBar,
      stackShadowOpacity: b.stackShadowOpacity,
      timeLeftTrackOpacity: b.timeLeftTrackOpacity,
      factCardRadius: b.factCardRadius,
      tintOpacity: b.tintOpacity,
      fillOpacity: b.fillOpacity,
      dividerOpacity: b.dividerOpacity,
      factPadding: b.factPadding,
      bannerPadding: b.bannerPadding,
      countColumn: b.countColumn,
      glassEdgeOpacity: b.glassEdgeOpacity,
      searchPadding: b.searchPadding,
      searchPaddingMaterial: b.searchPaddingMaterial,
      searchIconInset: b.searchIconInset,
      boldStroke: b.boldStroke,
      statusDot: b.statusDot,
      tightGap: b.tightGap,
      inlineIcon: b.inlineIcon,
      smallIcon: b.smallIcon,
      rowLeading: b.rowLeading,
      scrubberHeight: b.scrubberHeight,
      eventDot: b.eventDot,
      todayMark: b.todayMark,
      scrollToPast: b.scrollToPast,
      timelineDot: b.timelineDot,
      badgePadding: b.badgePadding,
      badgeIcon: b.badgeIcon,
      globeReveal: b.globeReveal,
      slide: b.slide,
      edgeFade: b.edgeFade,
    );
    expect(same.tabBarHeight, a.tabBarHeight);
    expect(changed.tabBarHeight, b.tabBarHeight);
    expect(same.tabIconSize, a.tabIconSize);
    expect(changed.tabIconSize, b.tabIconSize);
    expect(same.tabLabelSize, a.tabLabelSize);
    expect(changed.tabLabelSize, b.tabLabelSize);
    expect(same.tabIndicatorOpacity, a.tabIndicatorOpacity);
    expect(changed.tabIndicatorOpacity, b.tabIndicatorOpacity);
    expect(same.glassTintOpacity, a.glassTintOpacity);
    expect(changed.glassTintOpacity, b.glassTintOpacity);
    expect(same.dialogScrimOpacity, a.dialogScrimOpacity);
    expect(changed.dialogScrimOpacity, b.dialogScrimOpacity);
    expect(same.compactControl, a.compactControl);
    expect(changed.compactControl, b.compactControl);
    expect(same.flag, a.flag);
    expect(changed.flag, b.flag);
    expect(same.flagLarge, a.flagLarge);
    expect(changed.flagLarge, b.flagLarge);
    expect(same.aboveCapitals, a.aboveCapitals);
    expect(changed.aboveCapitals, b.aboveCapitals);
    expect(same.paletteBarHeight, a.paletteBarHeight);
    expect(changed.paletteBarHeight, b.paletteBarHeight);
    expect(same.bestWayText, a.bestWayText);
    expect(changed.bestWayText, b.bestWayText);
    expect(same.scrollToField, a.scrollToField);
    expect(changed.scrollToField, b.scrollToField);
    expect(same.fade, a.fade);
    expect(changed.fade, b.fade);
    expect(same.topShadeOpacity, a.topShadeOpacity);
    expect(changed.topShadeOpacity, b.topShadeOpacity);
    expect(same.accessBarHeight, a.accessBarHeight);
    expect(changed.accessBarHeight, b.accessBarHeight);
    expect(same.filteredOutOpacity, a.filteredOutOpacity);
    expect(changed.filteredOutOpacity, b.filteredOutOpacity);
    expect(same.emptyPartOpacity, a.emptyPartOpacity);
    expect(changed.emptyPartOpacity, b.emptyPartOpacity);
    expect(same.placeRow, a.placeRow);
    expect(changed.placeRow, b.placeRow);
    expect(same.rowPadding, a.rowPadding);
    expect(changed.rowPadding, b.rowPadding);
    expect(same.flagSmall, a.flagSmall);
    expect(changed.flagSmall, b.flagSmall);
    expect(same.flagHero, a.flagHero);
    expect(changed.flagHero, b.flagHero);
    expect(same.tuckedCard, a.tuckedCard);
    expect(changed.tuckedCard, b.tuckedCard);
    expect(same.capsTracking, a.capsTracking);
    expect(changed.capsTracking, b.capsTracking);
    expect(same.headlineCapsTracking, a.headlineCapsTracking);
    expect(changed.headlineCapsTracking, b.headlineCapsTracking);
    expect(same.roundedCard, a.roundedCard);
    expect(changed.roundedCard, b.roundedCard);
    expect(same.documentElevation, a.documentElevation);
    expect(changed.documentElevation, b.documentElevation);
    expect(same.stackShadowBlur, a.stackShadowBlur);
    expect(changed.stackShadowBlur, b.stackShadowBlur);
    expect(same.stackShadowLift, a.stackShadowLift);
    expect(changed.stackShadowLift, b.stackShadowLift);
    expect(same.timeLeftBar, a.timeLeftBar);
    expect(changed.timeLeftBar, b.timeLeftBar);
    expect(same.stackShadowOpacity, a.stackShadowOpacity);
    expect(changed.stackShadowOpacity, b.stackShadowOpacity);
    expect(same.timeLeftTrackOpacity, a.timeLeftTrackOpacity);
    expect(changed.timeLeftTrackOpacity, b.timeLeftTrackOpacity);
    expect(same.factCardRadius, a.factCardRadius);
    expect(changed.factCardRadius, b.factCardRadius);
    expect(same.tintOpacity, a.tintOpacity);
    expect(changed.tintOpacity, b.tintOpacity);
    expect(same.fillOpacity, a.fillOpacity);
    expect(changed.fillOpacity, b.fillOpacity);
    expect(same.dividerOpacity, a.dividerOpacity);
    expect(changed.dividerOpacity, b.dividerOpacity);
    expect(same.factPadding, a.factPadding);
    expect(changed.factPadding, b.factPadding);
    expect(same.bannerPadding, a.bannerPadding);
    expect(changed.bannerPadding, b.bannerPadding);
    expect(same.countColumn, a.countColumn);
    expect(changed.countColumn, b.countColumn);
    expect(same.glassEdgeOpacity, a.glassEdgeOpacity);
    expect(changed.glassEdgeOpacity, b.glassEdgeOpacity);
    expect(same.searchPadding, a.searchPadding);
    expect(changed.searchPadding, b.searchPadding);
    expect(same.searchPaddingMaterial, a.searchPaddingMaterial);
    expect(changed.searchPaddingMaterial, b.searchPaddingMaterial);
    expect(same.searchIconInset, a.searchIconInset);
    expect(changed.searchIconInset, b.searchIconInset);
    expect(same.boldStroke, a.boldStroke);
    expect(changed.boldStroke, b.boldStroke);
    expect(same.statusDot, a.statusDot);
    expect(changed.statusDot, b.statusDot);
    expect(same.tightGap, a.tightGap);
    expect(changed.tightGap, b.tightGap);
    expect(same.inlineIcon, a.inlineIcon);
    expect(changed.inlineIcon, b.inlineIcon);
    expect(same.smallIcon, a.smallIcon);
    expect(changed.smallIcon, b.smallIcon);
    expect(same.rowLeading, a.rowLeading);
    expect(changed.rowLeading, b.rowLeading);
    expect(same.scrubberHeight, a.scrubberHeight);
    expect(changed.scrubberHeight, b.scrubberHeight);
    expect(same.eventDot, a.eventDot);
    expect(changed.eventDot, b.eventDot);
    expect(same.todayMark, a.todayMark);
    expect(changed.todayMark, b.todayMark);
    expect(same.scrollToPast, a.scrollToPast);
    expect(changed.scrollToPast, b.scrollToPast);
    expect(same.timelineDot, a.timelineDot);
    expect(changed.timelineDot, b.timelineDot);
    expect(same.badgePadding, a.badgePadding);
    expect(changed.badgePadding, b.badgePadding);
    expect(same.badgeIcon, a.badgeIcon);
    expect(changed.badgeIcon, b.badgeIcon);
    expect(same.globeReveal, a.globeReveal);
    expect(changed.globeReveal, b.globeReveal);
    expect(same.slide, a.slide);
    expect(changed.slide, b.slide);
    expect(same.edgeFade, a.edgeFade);
    expect(changed.edgeFade, b.edgeFade);
  });

  test('lerp blends sizes and switches durations halfway', () {
    expect(a.lerp(null, 0.5), same(a));
    final half = a.lerp(b, 0.5);
    final quarter = a.lerp(b, 0.25);
    expect(half.tabBarHeight, closeTo(a.tabBarHeight * 1.5, 1e-9));
    expect(half.tabIconSize, closeTo(a.tabIconSize * 1.5, 1e-9));
    expect(half.tabLabelSize, closeTo(a.tabLabelSize * 1.5, 1e-9));
    expect(
      half.tabIndicatorOpacity,
      closeTo(a.tabIndicatorOpacity * 1.5, 1e-9),
    );
    expect(half.glassTintOpacity, closeTo(a.glassTintOpacity * 1.5, 1e-9));
    expect(half.dialogScrimOpacity, closeTo(a.dialogScrimOpacity * 1.5, 1e-9));
    expect(half.compactControl, closeTo(a.compactControl * 1.5, 1e-9));
    expect(half.flag, closeTo(a.flag * 1.5, 1e-9));
    expect(half.flagLarge, closeTo(a.flagLarge * 1.5, 1e-9));
    expect(half.aboveCapitals, closeTo(a.aboveCapitals * 1.5, 1e-9));
    expect(half.paletteBarHeight, closeTo(a.paletteBarHeight * 1.5, 1e-9));
    expect(half.bestWayText, closeTo(a.bestWayText * 1.5, 1e-9));
    expect(half.scrollToField, b.scrollToField);
    expect(quarter.scrollToField, a.scrollToField);
    expect(half.fade, b.fade);
    expect(quarter.fade, a.fade);
    expect(half.topShadeOpacity, closeTo(a.topShadeOpacity * 1.5, 1e-9));
    expect(half.accessBarHeight, closeTo(a.accessBarHeight * 1.5, 1e-9));
    expect(half.filteredOutOpacity, closeTo(a.filteredOutOpacity * 1.5, 1e-9));
    expect(half.emptyPartOpacity, closeTo(a.emptyPartOpacity * 1.5, 1e-9));
    expect(half.placeRow, closeTo(a.placeRow * 1.5, 1e-9));
    expect(half.rowPadding, closeTo(a.rowPadding * 1.5, 1e-9));
    expect(half.flagSmall, closeTo(a.flagSmall * 1.5, 1e-9));
    expect(half.flagHero, closeTo(a.flagHero * 1.5, 1e-9));
    expect(half.tuckedCard, closeTo(a.tuckedCard * 1.5, 1e-9));
    expect(half.capsTracking, closeTo(a.capsTracking * 1.5, 1e-9));
    expect(
      half.headlineCapsTracking,
      closeTo(a.headlineCapsTracking * 1.5, 1e-9),
    );
    expect(half.roundedCard, closeTo(a.roundedCard * 1.5, 1e-9));
    expect(half.documentElevation, closeTo(a.documentElevation * 1.5, 1e-9));
    expect(half.stackShadowBlur, closeTo(a.stackShadowBlur * 1.5, 1e-9));
    expect(half.stackShadowLift, closeTo(a.stackShadowLift * 1.5, 1e-9));
    expect(half.timeLeftBar, closeTo(a.timeLeftBar * 1.5, 1e-9));
    expect(half.stackShadowOpacity, closeTo(a.stackShadowOpacity * 1.5, 1e-9));
    expect(
      half.timeLeftTrackOpacity,
      closeTo(a.timeLeftTrackOpacity * 1.5, 1e-9),
    );
    expect(half.factCardRadius, closeTo(a.factCardRadius * 1.5, 1e-9));
    expect(half.tintOpacity, closeTo(a.tintOpacity * 1.5, 1e-9));
    expect(half.fillOpacity, closeTo(a.fillOpacity * 1.5, 1e-9));
    expect(half.dividerOpacity, closeTo(a.dividerOpacity * 1.5, 1e-9));
    expect(half.factPadding, closeTo(a.factPadding * 1.5, 1e-9));
    expect(half.bannerPadding, closeTo(a.bannerPadding * 1.5, 1e-9));
    expect(half.countColumn, closeTo(a.countColumn * 1.5, 1e-9));
    expect(half.glassEdgeOpacity, closeTo(a.glassEdgeOpacity * 1.5, 1e-9));
    expect(half.searchPadding, closeTo(a.searchPadding * 1.5, 1e-9));
    expect(
      half.searchPaddingMaterial,
      closeTo(a.searchPaddingMaterial * 1.5, 1e-9),
    );
    expect(half.searchIconInset, closeTo(a.searchIconInset * 1.5, 1e-9));
    expect(half.boldStroke, closeTo(a.boldStroke * 1.5, 1e-9));
    expect(half.statusDot, closeTo(a.statusDot * 1.5, 1e-9));
    expect(half.tightGap, closeTo(a.tightGap * 1.5, 1e-9));
    expect(half.inlineIcon, closeTo(a.inlineIcon * 1.5, 1e-9));
    expect(half.smallIcon, closeTo(a.smallIcon * 1.5, 1e-9));
    expect(half.rowLeading, closeTo(a.rowLeading * 1.5, 1e-9));
    expect(half.scrubberHeight, closeTo(a.scrubberHeight * 1.5, 1e-9));
    expect(half.eventDot, closeTo(a.eventDot * 1.5, 1e-9));
    expect(half.todayMark, closeTo(a.todayMark * 1.5, 1e-9));
    expect(half.scrollToPast, b.scrollToPast);
    expect(quarter.scrollToPast, a.scrollToPast);
    expect(half.timelineDot, closeTo(a.timelineDot * 1.5, 1e-9));
    expect(half.badgePadding, closeTo(a.badgePadding * 1.5, 1e-9));
    expect(half.badgeIcon, closeTo(a.badgeIcon * 1.5, 1e-9));
    expect(half.globeReveal, b.globeReveal);
    expect(quarter.globeReveal, a.globeReveal);
    expect(half.slide, b.slide);
    expect(quarter.slide, a.slide);
    expect(half.edgeFade, closeTo(a.edgeFade * 1.5, 1e-9));
    // Overshooting curves are clamped to the two ends.
    expect(a.lerp(b, 2).tabBarHeight, b.tabBarHeight);
    expect(a.lerp(b, -1).tabBarHeight, a.tabBarHeight);
  });

  testWidgets('is read from the theme, with a fallback', (tester) async {
    late BuildContext withTokens;
    late BuildContext without;
    await tester.pumpWidget(
      Column(
        children: [
          Theme(
            data: ThemeData(extensions: const [b]),
            child: Builder(
              builder: (context) {
                withTokens = context;
                return const SizedBox.shrink();
              },
            ),
          ),
          Theme(
            data: ThemeData(),
            child: Builder(
              builder: (context) {
                without = context;
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
    expect(withTokens.mapTokens, same(b));
    expect(without.mapTokens, same(a));
  });
}
