import 'package:material_ui/material_ui.dart';

/// Colours that mean how you get into a place. Nothing else in the app has a
/// hue, so these always mean the same. People choose a set in the settings.
///
/// How far apart they look over night, green and desert ground, also for
/// colour-blind people, is held by a test; see ADR 0018. Text never uses them:
/// they sit next to it as a mark.
@immutable
final class MapColors extends ThemeExtension<MapColors> {
  const new _({
    required this.noVisa,
    required this.covered,
    required this.onArrival,
    required this.online,
    required this.embassy,
    this.restricted,
  });

  /// Green, turquoise, blue, magenta: the harder, the further from green. What
  /// is closed stays dark.
  static const MapColors greenToBlue = MapColors._(
    noVisa: Color(0xFF40FF8F),
    covered: Color(0xFFFF8800),
    onArrival: Color(0xFF2DC8E0),
    online: Color(0xFF6774E6),
    embassy: Color(0xFFE02271),
  );

  /// Green, yellow, orange, red: the harder, the redder. What a visa or permit
  /// of yours opens is blue, outside that order.
  static const MapColors greenToRed = MapColors._(
    noVisa: Color(0xFF3BBB67),
    covered: Color(0xFF52BBEB),
    onArrival: Color(0xFFF9E301),
    online: Color(0xFFF4851B),
    embassy: Color(0xFFDB2A2F),
    restricted: Color(0xFF955376),
  );

  /// As far apart as possible for red-, green- and blue-blind people. What is
  /// closed stays dark.
  static const MapColors colorBlind = MapColors._(
    noVisa: Color(0xFFDFCF00),
    covered: Color(0xFFFC4F1D),
    onArrival: Color(0xFF84BDDF),
    online: Color(0xFF2054FF),
    embassy: Color(0xFF9C4A94),
  );

  /// A document with little time left: yellow.
  static const Color expiring = Color(0xFFFFD60A);

  /// A document with next to no time left: red. The scheme's error colour is
  /// a pale pink, made for text.
  static const Color almostExpired = Color(0xFFFF453A);

  /// How much of a colour covers the ground of the globe.
  static const double litOpacity = 0.62;

  /// How much of a colour draws the border of a place.
  static const double litBorderOpacity = 0.6;

  /// Space around the globe.
  static const Color space = Color(0xFF000000);

  /// Darkens a place without a colour, so that it looks unlit by day too.
  static const Color unlit = Color(0x99060A14);

  /// Border of a place without a colour.
  static const Color unlitBorder = Color(0x59FFFFFF);

  /// Border of the selected place.
  static const Color selectedBorder = Color(0xFFFFFFFF);

  /// The country of your passport, in every set.
  static const Color home = Color(0xFFFFFFFF);

  /// No visa needed.
  final Color noVisa;

  /// Covered by a visa or permit you hold.
  final Color covered;

  /// Visa on arrival.
  final Color onArrival;

  /// Visa through the internet.
  final Color online;

  /// Visa from an embassy.
  final Color embassy;

  /// Closed, or with a special permit; `null` leaves it dark on the globe.
  final Color? restricted;

  /// The sets are complete; there is nothing to replace.
  @override
  MapColors copyWith() => this;

  /// Changes at once: every step would colour the whole globe again.
  @override
  MapColors lerp(MapColors? other, double t) => t < 0.5 ? this : other ?? this;
}
