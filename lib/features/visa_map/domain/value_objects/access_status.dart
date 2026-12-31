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

  /// The group a filter and the counts put this in: your own country needs no
  /// more than what you hold, like the ones your visas are for.
  ///
  /// @ensures result != AccessStatus.home
  /// @ensures this == AccessStatus.home || result == this
  AccessStatus get group => this == .home ? .covered : this;

  /// The five answers the rules can give, for the legend and the filters.
  static const List<AccessStatus> groups = [
    noVisa,
    onArrival,
    online,
    embassy,
    restricted,
  ];

  /// The legend's answers: [covered] by a document of yours, then [groups].
  static const List<AccessStatus> shown = [covered, ...groups];

  /// Whether you can enter without an embassy visit. The statuses are
  /// declared easiest first, so these are exactly the ones before [embassy]
  /// (index 5; pur reads no `.index` of a named value, ADR 0030).
  ///
  /// @ensures result == (index < 5)
  bool get isReachable => switch (this) {
    .home || .noVisa || .covered || .onArrival || .online => true,
    .embassy || .restricted || .noData || .notSet => false,
  };

  /// Whether this is easier than [other].
  bool isEasierThan(AccessStatus other) => index < other.index;
}
