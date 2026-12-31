import 'package:material_ui/material_ui.dart';

/// Visado's own design values: the map's tab bar, drawers, flags, globe,
/// timeline and visa rows.
///
/// Read it with `context.mapTokens`. The app registers it in its `ThemeData`
/// next to `appDesignTokens`; without that, [regular] is used, so a widget
/// can always read it.
@immutable
final class AppMapTokens extends ThemeExtension<AppMapTokens> {
  /// Creates the tokens.
  const new({
    required this.tabBarHeight,
    required this.tabIconSize,
    required this.tabLabelSize,
    required this.tabIndicatorOpacity,
    required this.glassTintOpacity,
    required this.dialogScrimOpacity,
    required this.compactControl,
    required this.flag,
    required this.flagLarge,
    required this.aboveCapitals,
    required this.paletteBarHeight,
    required this.bestWayText,
    required this.scrollToField,
    required this.fade,
    required this.topShadeOpacity,
    required this.accessBarHeight,
    required this.filteredOutOpacity,
    required this.emptyPartOpacity,
    required this.placeRow,
    required this.rowPadding,
    required this.flagSmall,
    required this.flagHero,
    required this.tuckedCard,
    required this.capsTracking,
    required this.headlineCapsTracking,
    required this.roundedCard,
    required this.documentElevation,
    required this.stackShadowBlur,
    required this.stackShadowLift,
    required this.timeLeftBar,
    required this.stackShadowOpacity,
    required this.timeLeftTrackOpacity,
    required this.factCardRadius,
    required this.tintOpacity,
    required this.fillOpacity,
    required this.dividerOpacity,
    required this.factPadding,
    required this.bannerPadding,
    required this.countColumn,
    required this.glassEdgeOpacity,
    required this.searchPadding,
    required this.searchPaddingMaterial,
    required this.searchIconInset,
    required this.boldStroke,
    required this.statusDot,
    required this.tightGap,
    required this.inlineIcon,
    required this.smallIcon,
    required this.rowLeading,
    required this.scrubberHeight,
    required this.eventDot,
    required this.todayMark,
    required this.scrollToPast,
    required this.timelineDot,
    required this.badgePadding,
    required this.badgeIcon,
    required this.globeReveal,
    required this.slide,
    required this.edgeFade,
  });

  /// Visado's values.
  static const AppMapTokens regular = AppMapTokens(
    tabBarHeight: 94,
    tabIconSize: 21,
    tabLabelSize: 10,
    tabIndicatorOpacity: 0.16,
    glassTintOpacity: 0.8,
    dialogScrimOpacity: 0.85,
    compactControl: 44,
    flag: 28,
    flagLarge: 32,
    aboveCapitals: 6,
    paletteBarHeight: 10,
    bestWayText: 22,
    scrollToField: Duration(milliseconds: 250),
    fade: Duration(milliseconds: 200),
    topShadeOpacity: 0.7,
    accessBarHeight: 8,
    filteredOutOpacity: 0.25,
    emptyPartOpacity: 0.18,
    placeRow: 64,
    rowPadding: 10,
    flagSmall: 24,
    flagHero: 40,
    tuckedCard: 18,
    capsTracking: 0.6,
    headlineCapsTracking: 0.5,
    roundedCard: 24,
    documentElevation: 2,
    stackShadowBlur: 12,
    stackShadowLift: 4,
    timeLeftBar: 4,
    stackShadowOpacity: 0.12,
    timeLeftTrackOpacity: 0.15,
    factCardRadius: 22,
    tintOpacity: 0.2,
    fillOpacity: 0.07,
    dividerOpacity: 0.15,
    factPadding: 14,
    bannerPadding: 18,
    countColumn: 56,
    glassEdgeOpacity: 0.14,
    searchPadding: 11,
    searchPaddingMaterial: 13,
    searchIconInset: 14,
    boldStroke: 2,
    statusDot: 10,
    tightGap: 6,
    inlineIcon: 14,
    smallIcon: 16,
    rowLeading: 42,
    scrubberHeight: 52,
    eventDot: 6,
    todayMark: 14,
    scrollToPast: Duration(milliseconds: 400),
    timelineDot: 14,
    badgePadding: 10,
    badgeIcon: 13,
    globeReveal: Duration(milliseconds: 500),
    slide: Duration(milliseconds: 250),
    edgeFade: 32,
  );

  /// The floating tab bar with the space around it: what lists leave free at
  /// their end.
  final double tabBarHeight;

  /// An icon in the drawn tab bar, as in Apple's.
  final double tabIconSize;

  /// A label in the drawn tab bar, as in Apple's, so the longest word keeps
  /// clear of the oval.
  final double tabLabelSize;

  /// How strong the oval behind the chosen tab is.
  final double tabIndicatorOpacity;

  /// How much of the surface colour tints the glass.
  final double glassTintOpacity;

  /// The shade behind a confirmation dialog: dark enough that native views
  /// below do not shine through its blur.
  final double dialogScrimOpacity;

  /// A round button on a drawer, the banner on the map and the search field:
  /// smaller than a regular control.
  final double compactControl;

  /// A flag next to a name.
  final double flag;

  /// A flag leading a row or heading a page.
  final double flagLarge;

  /// Empty space in a line of a title above its capitals; a bar next to it gets
  /// as much above and below to look evenly placed.
  final double aboveCapitals;

  /// The bar that samples the map colours in settings; its ends are fully
  /// round.
  final double paletteBarHeight;

  /// The best way into a country, set larger than the others.
  final double bestWayText;

  /// Scrolling to a field that still needs filling in.
  final Duration scrollToField;

  /// Something on the map fading in or out, or a bar changing.
  final Duration fade;

  /// The shade at the top of the map that keeps the search field readable over
  /// the globe.
  final double topShadeOpacity;

  /// The bar that shows how many places each way in has; its ends are fully
  /// round.
  final double accessBarHeight;

  /// A part of the access bar that the filter leaves out.
  final double filteredOutOpacity;

  /// The ink of a part of a bar that has no colour of its own.
  final double emptyPartOpacity;

  /// The least height of a row that names a place and what it takes to go
  /// there.
  final double placeRow;

  /// Space above and below the text of a place's row.
  final double rowPadding;

  /// A flag on a document peeking out of the stack, or in a comparison.
  final double flagSmall;

  /// The flag on the front document of a stack.
  final double flagHero;

  /// How much of each document in a stack the next one covers.
  final double tuckedCard;

  /// Letter spacing of a country's name in capitals on a document.
  final double capsTracking;

  /// Letter spacing of a document's kind in large capitals.
  final double headlineCapsTracking;

  /// The corners of a document card and of the timeline scrubber.
  final double roundedCard;

  /// How high a document card stands off the page.
  final double documentElevation;

  /// How soft the shadow is that a card in a stack casts on the one behind.
  final double stackShadowBlur;

  /// How far up that shadow falls.
  final double stackShadowLift;

  /// How thick the bar of time left is, at the bottom of a card.
  final double timeLeftBar;

  /// How dark that shadow is.
  final double stackShadowOpacity;

  /// The ink of the part of the bar of time left that is used up.
  final double timeLeftTrackOpacity;

  /// The corners of a card of facts about a country.
  final double factCardRadius;

  /// How much of a status colour tints a card.
  final double tintOpacity;

  /// The ink that fills a card without a colour.
  final double fillOpacity;

  /// The ink of a line between the facts on a card.
  final double dividerOpacity;

  /// Space above and below each fact on a card.
  final double factPadding;

  /// Space at the sides of the banner on the map.
  final double bannerPadding;

  /// The least width of a count of places that open or close.
  final double countColumn;

  /// The thin bright edge of a field of glass.
  final double glassEdgeOpacity;

  /// Space above and below the text in Apple's search field.
  final double searchPadding;

  /// Space above and below the text in Android's search field.
  final double searchPaddingMaterial;

  /// Space before the magnifier in Apple's search field.
  final double searchIconInset;

  /// A bold line: the edge of what is chosen, a dot without a colour and the
  /// line of the timeline.
  final double boldStroke;

  /// The dot of a status colour.
  final double statusDot;

  /// A small gap between a dot, a word and an arrow.
  final double tightGap;

  /// An icon among words, such as the arrow of a change.
  final double inlineIcon;

  /// A small icon at the end or start of a row.
  final double smallIcon;

  /// Room for the picture or number before a row's words, so that the words
  /// start in one line.
  final double rowLeading;

  /// The track of the timeline scrubber, with its marks.
  final double scrubberHeight;

  /// A dot on the timeline scrubber for a day on which something changes.
  final double eventDot;

  /// The line on the timeline scrubber that marks today.
  final double todayMark;

  /// Scrolling the timeline back to the days that have passed.
  final Duration scrollToPast;

  /// The dot of today on the timeline, and the room for the line and the dots.
  final double timelineDot;

  /// Space at the sides of the badge of the best day.
  final double badgePadding;

  /// The star in the badge of the best day.
  final double badgeIcon;

  /// The web globe fading in once it has drawn.
  final Duration globeReveal;

  /// Things that make way for each other: a button sliding in beside others,
  /// the parts of the access bar.
  final Duration slide;

  /// How far in from the edge a row that scrolls on fades out, to show there
  /// is more of it.
  final double edgeFade;

  @override
  AppMapTokens copyWith({
    double? tabBarHeight,
    double? tabIconSize,
    double? tabLabelSize,
    double? tabIndicatorOpacity,
    double? glassTintOpacity,
    double? dialogScrimOpacity,
    double? compactControl,
    double? flag,
    double? flagLarge,
    double? aboveCapitals,
    double? paletteBarHeight,
    double? bestWayText,
    Duration? scrollToField,
    Duration? fade,
    double? topShadeOpacity,
    double? accessBarHeight,
    double? filteredOutOpacity,
    double? emptyPartOpacity,
    double? placeRow,
    double? rowPadding,
    double? flagSmall,
    double? flagHero,
    double? tuckedCard,
    double? capsTracking,
    double? headlineCapsTracking,
    double? roundedCard,
    double? documentElevation,
    double? stackShadowBlur,
    double? stackShadowLift,
    double? timeLeftBar,
    double? stackShadowOpacity,
    double? timeLeftTrackOpacity,
    double? factCardRadius,
    double? tintOpacity,
    double? fillOpacity,
    double? dividerOpacity,
    double? factPadding,
    double? bannerPadding,
    double? countColumn,
    double? glassEdgeOpacity,
    double? searchPadding,
    double? searchPaddingMaterial,
    double? searchIconInset,
    double? boldStroke,
    double? statusDot,
    double? tightGap,
    double? inlineIcon,
    double? smallIcon,
    double? rowLeading,
    double? scrubberHeight,
    double? eventDot,
    double? todayMark,
    Duration? scrollToPast,
    double? timelineDot,
    double? badgePadding,
    double? badgeIcon,
    Duration? globeReveal,
    Duration? slide,
    double? edgeFade,
  }) => AppMapTokens(
    tabBarHeight: tabBarHeight ?? this.tabBarHeight,
    tabIconSize: tabIconSize ?? this.tabIconSize,
    tabLabelSize: tabLabelSize ?? this.tabLabelSize,
    tabIndicatorOpacity: tabIndicatorOpacity ?? this.tabIndicatorOpacity,
    glassTintOpacity: glassTintOpacity ?? this.glassTintOpacity,
    dialogScrimOpacity: dialogScrimOpacity ?? this.dialogScrimOpacity,
    compactControl: compactControl ?? this.compactControl,
    flag: flag ?? this.flag,
    flagLarge: flagLarge ?? this.flagLarge,
    aboveCapitals: aboveCapitals ?? this.aboveCapitals,
    paletteBarHeight: paletteBarHeight ?? this.paletteBarHeight,
    bestWayText: bestWayText ?? this.bestWayText,
    scrollToField: scrollToField ?? this.scrollToField,
    fade: fade ?? this.fade,
    topShadeOpacity: topShadeOpacity ?? this.topShadeOpacity,
    accessBarHeight: accessBarHeight ?? this.accessBarHeight,
    filteredOutOpacity: filteredOutOpacity ?? this.filteredOutOpacity,
    emptyPartOpacity: emptyPartOpacity ?? this.emptyPartOpacity,
    placeRow: placeRow ?? this.placeRow,
    rowPadding: rowPadding ?? this.rowPadding,
    flagSmall: flagSmall ?? this.flagSmall,
    flagHero: flagHero ?? this.flagHero,
    tuckedCard: tuckedCard ?? this.tuckedCard,
    capsTracking: capsTracking ?? this.capsTracking,
    headlineCapsTracking: headlineCapsTracking ?? this.headlineCapsTracking,
    roundedCard: roundedCard ?? this.roundedCard,
    documentElevation: documentElevation ?? this.documentElevation,
    stackShadowBlur: stackShadowBlur ?? this.stackShadowBlur,
    stackShadowLift: stackShadowLift ?? this.stackShadowLift,
    timeLeftBar: timeLeftBar ?? this.timeLeftBar,
    stackShadowOpacity: stackShadowOpacity ?? this.stackShadowOpacity,
    timeLeftTrackOpacity: timeLeftTrackOpacity ?? this.timeLeftTrackOpacity,
    factCardRadius: factCardRadius ?? this.factCardRadius,
    tintOpacity: tintOpacity ?? this.tintOpacity,
    fillOpacity: fillOpacity ?? this.fillOpacity,
    dividerOpacity: dividerOpacity ?? this.dividerOpacity,
    factPadding: factPadding ?? this.factPadding,
    bannerPadding: bannerPadding ?? this.bannerPadding,
    countColumn: countColumn ?? this.countColumn,
    glassEdgeOpacity: glassEdgeOpacity ?? this.glassEdgeOpacity,
    searchPadding: searchPadding ?? this.searchPadding,
    searchPaddingMaterial: searchPaddingMaterial ?? this.searchPaddingMaterial,
    searchIconInset: searchIconInset ?? this.searchIconInset,
    boldStroke: boldStroke ?? this.boldStroke,
    statusDot: statusDot ?? this.statusDot,
    tightGap: tightGap ?? this.tightGap,
    inlineIcon: inlineIcon ?? this.inlineIcon,
    smallIcon: smallIcon ?? this.smallIcon,
    rowLeading: rowLeading ?? this.rowLeading,
    scrubberHeight: scrubberHeight ?? this.scrubberHeight,
    eventDot: eventDot ?? this.eventDot,
    todayMark: todayMark ?? this.todayMark,
    scrollToPast: scrollToPast ?? this.scrollToPast,
    timelineDot: timelineDot ?? this.timelineDot,
    badgePadding: badgePadding ?? this.badgePadding,
    badgeIcon: badgeIcon ?? this.badgeIcon,
    globeReveal: globeReveal ?? this.globeReveal,
    slide: slide ?? this.slide,
    edgeFade: edgeFade ?? this.edgeFade,
  );

  @override
  AppMapTokens lerp(covariant AppMapTokens? other, double progress) {
    if (other == null) return this;
    // Curves that overshoot would extrapolate past either end; a duration
    // does not blend, so the nearer theme's wins.
    final t = progress.clamp(0.0, 1.0);
    final nearer = t >= 0.5 ? other : this;
    return AppMapTokens(
      tabBarHeight: tabBarHeight + (other.tabBarHeight - tabBarHeight) * t,
      tabIconSize: tabIconSize + (other.tabIconSize - tabIconSize) * t,
      tabLabelSize: tabLabelSize + (other.tabLabelSize - tabLabelSize) * t,
      tabIndicatorOpacity:
          tabIndicatorOpacity +
          (other.tabIndicatorOpacity - tabIndicatorOpacity) * t,
      glassTintOpacity:
          glassTintOpacity + (other.glassTintOpacity - glassTintOpacity) * t,
      dialogScrimOpacity:
          dialogScrimOpacity +
          (other.dialogScrimOpacity - dialogScrimOpacity) * t,
      compactControl:
          compactControl + (other.compactControl - compactControl) * t,
      flag: flag + (other.flag - flag) * t,
      flagLarge: flagLarge + (other.flagLarge - flagLarge) * t,
      aboveCapitals: aboveCapitals + (other.aboveCapitals - aboveCapitals) * t,
      paletteBarHeight:
          paletteBarHeight + (other.paletteBarHeight - paletteBarHeight) * t,
      bestWayText: bestWayText + (other.bestWayText - bestWayText) * t,
      scrollToField: nearer.scrollToField,
      fade: nearer.fade,
      topShadeOpacity:
          topShadeOpacity + (other.topShadeOpacity - topShadeOpacity) * t,
      accessBarHeight:
          accessBarHeight + (other.accessBarHeight - accessBarHeight) * t,
      filteredOutOpacity:
          filteredOutOpacity +
          (other.filteredOutOpacity - filteredOutOpacity) * t,
      emptyPartOpacity:
          emptyPartOpacity + (other.emptyPartOpacity - emptyPartOpacity) * t,
      placeRow: placeRow + (other.placeRow - placeRow) * t,
      rowPadding: rowPadding + (other.rowPadding - rowPadding) * t,
      flagSmall: flagSmall + (other.flagSmall - flagSmall) * t,
      flagHero: flagHero + (other.flagHero - flagHero) * t,
      tuckedCard: tuckedCard + (other.tuckedCard - tuckedCard) * t,
      capsTracking: capsTracking + (other.capsTracking - capsTracking) * t,
      headlineCapsTracking:
          headlineCapsTracking +
          (other.headlineCapsTracking - headlineCapsTracking) * t,
      roundedCard: roundedCard + (other.roundedCard - roundedCard) * t,
      documentElevation:
          documentElevation + (other.documentElevation - documentElevation) * t,
      stackShadowBlur:
          stackShadowBlur + (other.stackShadowBlur - stackShadowBlur) * t,
      stackShadowLift:
          stackShadowLift + (other.stackShadowLift - stackShadowLift) * t,
      timeLeftBar: timeLeftBar + (other.timeLeftBar - timeLeftBar) * t,
      stackShadowOpacity:
          stackShadowOpacity +
          (other.stackShadowOpacity - stackShadowOpacity) * t,
      timeLeftTrackOpacity:
          timeLeftTrackOpacity +
          (other.timeLeftTrackOpacity - timeLeftTrackOpacity) * t,
      factCardRadius:
          factCardRadius + (other.factCardRadius - factCardRadius) * t,
      tintOpacity: tintOpacity + (other.tintOpacity - tintOpacity) * t,
      fillOpacity: fillOpacity + (other.fillOpacity - fillOpacity) * t,
      dividerOpacity:
          dividerOpacity + (other.dividerOpacity - dividerOpacity) * t,
      factPadding: factPadding + (other.factPadding - factPadding) * t,
      bannerPadding: bannerPadding + (other.bannerPadding - bannerPadding) * t,
      countColumn: countColumn + (other.countColumn - countColumn) * t,
      glassEdgeOpacity:
          glassEdgeOpacity + (other.glassEdgeOpacity - glassEdgeOpacity) * t,
      searchPadding: searchPadding + (other.searchPadding - searchPadding) * t,
      searchPaddingMaterial:
          searchPaddingMaterial +
          (other.searchPaddingMaterial - searchPaddingMaterial) * t,
      searchIconInset:
          searchIconInset + (other.searchIconInset - searchIconInset) * t,
      boldStroke: boldStroke + (other.boldStroke - boldStroke) * t,
      statusDot: statusDot + (other.statusDot - statusDot) * t,
      tightGap: tightGap + (other.tightGap - tightGap) * t,
      inlineIcon: inlineIcon + (other.inlineIcon - inlineIcon) * t,
      smallIcon: smallIcon + (other.smallIcon - smallIcon) * t,
      rowLeading: rowLeading + (other.rowLeading - rowLeading) * t,
      scrubberHeight:
          scrubberHeight + (other.scrubberHeight - scrubberHeight) * t,
      eventDot: eventDot + (other.eventDot - eventDot) * t,
      todayMark: todayMark + (other.todayMark - todayMark) * t,
      scrollToPast: nearer.scrollToPast,
      timelineDot: timelineDot + (other.timelineDot - timelineDot) * t,
      badgePadding: badgePadding + (other.badgePadding - badgePadding) * t,
      badgeIcon: badgeIcon + (other.badgeIcon - badgeIcon) * t,
      globeReveal: nearer.globeReveal,
      slide: nearer.slide,
      edgeFade: edgeFade + (other.edgeFade - edgeFade) * t,
    );
  }
}

/// Reads [AppMapTokens] from the theme.
extension MapTokens on BuildContext {
  /// The active [AppMapTokens], or [AppMapTokens.regular] when the theme has
  /// none.
  AppMapTokens get mapTokens =>
      Theme.of(this).extension<AppMapTokens>() ?? AppMapTokens.regular;
}
