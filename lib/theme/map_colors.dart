import 'package:material_ui/material_ui.dart';

/// Colours of the map, by what they mean.
///
/// Every pair stays apart for normal, red-blind and green-blind vision
/// (OKLab ΔE of at least 20 and 11), because any two places can be
/// neighbours. Change one only together with a new check of all pairs; see
/// ADR 0016. Text never uses these: they sit next to it as a mark.
@immutable
final class MapColors extends ThemeExtension<MapColors> {
  /// Creates a set of colours.
  const new({
    required this.sea,
    required this.land,
    required this.border,
    required this.outline,
    required this.home,
    required this.noVisa,
    required this.covered,
    required this.onArrival,
    required this.online,
    required this.embassy,
    required this.restricted,
    required this.expiring,
  });

  /// For dark themes.
  static const MapColors dark = MapColors(
    sea: Color(0xFF0A1628),
    land: Color(0xFF3A4660),
    border: Color(0xFF0A1628),
    outline: Color(0xFFFFFFFF),
    home: Color(0xFFFCFCF8),
    noVisa: Color(0xFF31E2D1),
    covered: Color(0xFF3CA2FB),
    onArrival: Color(0xFFD8EA3A),
    online: Color(0xFFE49642),
    embassy: Color(0xFF8F54B7),
    restricted: Color(0xFFC44032),
    expiring: Color(0xFFFFC65C),
  );

  /// For light themes.
  static const MapColors light = MapColors(
    sea: Color(0xFFDBE7F3),
    land: Color(0xFFB4BFCE),
    border: Color(0xFFF4F8FC),
    outline: Color(0xFF161B29),
    home: Color(0xFF161B29),
    noVisa: Color(0xFF157A61),
    covered: Color(0xFF1A4BC4),
    onArrival: Color(0xFFB2CC10),
    online: Color(0xFFD18006),
    embassy: Color(0xFF9F6EB5),
    restricted: Color(0xFF781D13),
    expiring: Color(0xFF9A5B00),
  );

  /// Water, behind everything.
  final Color sea;

  /// Land about which nothing is known.
  final Color land;

  /// Lines between places.
  final Color border;

  /// Line around the selected place.
  final Color outline;

  /// The country of your passport.
  final Color home;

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

  /// Closed, or with a special permit.
  final Color restricted;

  /// A document with little time left.
  final Color expiring;

  @override
  MapColors copyWith({
    Color? sea,
    Color? land,
    Color? border,
    Color? outline,
    Color? home,
    Color? noVisa,
    Color? covered,
    Color? onArrival,
    Color? online,
    Color? embassy,
    Color? restricted,
    Color? expiring,
  }) => MapColors(
    sea: sea ?? this.sea,
    land: land ?? this.land,
    border: border ?? this.border,
    outline: outline ?? this.outline,
    home: home ?? this.home,
    noVisa: noVisa ?? this.noVisa,
    covered: covered ?? this.covered,
    onArrival: onArrival ?? this.onArrival,
    online: online ?? this.online,
    embassy: embassy ?? this.embassy,
    restricted: restricted ?? this.restricted,
    expiring: expiring ?? this.expiring,
  );

  @override
  MapColors lerp(MapColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t) ?? a;
    return MapColors(
      sea: mix(sea, other.sea),
      land: mix(land, other.land),
      border: mix(border, other.border),
      outline: mix(outline, other.outline),
      home: mix(home, other.home),
      noVisa: mix(noVisa, other.noVisa),
      covered: mix(covered, other.covered),
      onArrival: mix(onArrival, other.onArrival),
      online: mix(online, other.online),
      embassy: mix(embassy, other.embassy),
      restricted: mix(restricted, other.restricted),
      expiring: mix(expiring, other.expiring),
    );
  }
}
