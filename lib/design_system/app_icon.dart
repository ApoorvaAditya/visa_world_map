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

  /// A list of posts.
  static const AppIcon posts = AppIcon._(
    material: Icons.article_outlined,
    sfSymbol: 'list.bullet',
  );

  /// Settings.
  static const AppIcon settings = AppIcon._(
    material: Icons.settings_outlined,
    sfSymbol: 'gearshape',
  );
}
