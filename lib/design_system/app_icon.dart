import 'package:material_ui/material_ui.dart';

/// An icon in both vocabularies: a Material glyph and an SF Symbol.
///
/// Adaptive widgets only accept [AppIcon]s, so an icon that would be missing
/// on one platform cannot be passed. Add new icons to [AppIcons].
@immutable
final class AppIcon {
  const new _({required this.material, required this.sfSymbol});

  /// Glyph used by Material widgets.
  final IconData material;

  /// SF Symbol name used by native Apple controls
  /// (see Apple's SF Symbols app for names).
  final String sfSymbol;
}

/// Every icon the app uses.
abstract final class AppIcons {
  /// Increase / add.
  static const AppIcon add = AppIcon._(material: Icons.add, sfSymbol: 'plus');

  /// Decrease / remove.
  static const AppIcon remove = AppIcon._(
    material: Icons.remove,
    sfSymbol: 'minus',
  );

  /// Settings.
  static const AppIcon settings = AppIcon._(
    material: Icons.settings_outlined,
    sfSymbol: 'gearshape',
  );

  /// Search.
  static const AppIcon search = AppIcon._(
    material: Icons.search,
    sfSymbol: 'magnifyingglass',
  );

  /// Clear or close.
  static const AppIcon close = AppIcon._(
    material: Icons.close,
    sfSymbol: 'xmark',
  );

  /// A date.
  static const AppIcon calendar = AppIcon._(
    material: Icons.calendar_today_outlined,
    sfSymbol: 'calendar',
  );

  /// A passport.
  static const AppIcon passport = AppIcon._(
    material: Icons.menu_book_outlined,
    sfSymbol: 'book.closed',
  );

  /// A visa.
  static const AppIcon visa = AppIcon._(
    material: Icons.approval_outlined,
    sfSymbol: 'checkmark.seal',
  );

  /// A residence permit.
  static const AppIcon permit = AppIcon._(
    material: Icons.badge_outlined,
    sfSymbol: 'person.text.rectangle',
  );

  /// Opens outside the app.
  static const AppIcon link = AppIcon._(
    material: Icons.open_in_new,
    sfSymbol: 'arrow.up.right.square',
  );

  /// Choose from a list.
  static const AppIcon choose = AppIcon._(
    material: Icons.expand_more,
    sfSymbol: 'chevron.down',
  );
}
