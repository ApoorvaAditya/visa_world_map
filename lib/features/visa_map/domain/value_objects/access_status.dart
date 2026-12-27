/// How easily you can enter a place. The map colours by it.
///
/// Declared easiest first: comparing indexes compares ease.
enum AccessStatus {
  /// A valid passport of yours is from here.
  home,

  /// No visa needed.
  noVisa,

  /// A visa or permit you hold is for here.
  covered,

  /// You get the visa or permit when you arrive.
  onArrival,

  /// You apply on the internet, without visiting an embassy.
  online,

  /// You need a visa from an embassy or consulate.
  embassy,

  /// Closed, or only with a special permit.
  restricted,

  /// None of your passports has rules for this place.
  noData,

  /// You have no valid passport, so nothing is known yet.
  notSet;

  /// The five answers the rules can give, for the legend and the filters.
  static const List<AccessStatus> groups = [
    noVisa,
    onArrival,
    online,
    embassy,
    restricted,
  ];

  /// Whether you can enter without an embassy visit. Your home does not count.
  bool get isReachable => switch (this) {
    noVisa || covered || onArrival || online => true,
    home || embassy || restricted || noData || notSet => false,
  };

  /// Whether this is easier than [other].
  bool isEasierThan(AccessStatus other) => index < other.index;
}
