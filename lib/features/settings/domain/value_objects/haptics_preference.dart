/// Whether the app may vibrate.
enum HapticsPreference {
  /// Never.
  off,

  /// Whenever the phone's own settings allow it. Apps cannot read those, nor
  /// go against them: the system itself leaves the vibration out.
  system,
}
