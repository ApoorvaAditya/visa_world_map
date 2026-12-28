import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/ui_style.dart';

/// An icon in every vocabulary: a Material glyph, a Cupertino glyph for what
/// Flutter draws on Apple platforms, and an SF Symbol for native controls.
///
/// Adaptive widgets only accept [AppIcon]s, so an icon that would be missing
/// on one platform cannot be passed. Add new icons to [AppIcons].
@immutable
final class AppIcon {
  const new _({
    required this.material,
    required this.cupertino,
    required this.sfSymbol,
  });

  /// Glyph used by Material widgets.
  final IconData material;

  /// Glyph that looks like Apple's.
  final IconData cupertino;

  /// SF Symbol name used by native Apple controls
  /// (see Apple's SF Symbols app for names).
  final String sfSymbol;

  /// The glyph for what Flutter draws on this platform.
  IconData of(BuildContext context) => switch (UiStyle.of(context)) {
    UiStyle.apple || UiStyle.appleDrawn => cupertino,
    UiStyle.material => material,
  };
}

/// Every icon the app uses.
abstract final class AppIcons {
  /// Increase / add.
  static const AppIcon add = AppIcon._(
    material: Icons.add,
    cupertino: CupertinoIcons.add,
    sfSymbol: 'plus',
  );

  /// Decrease / remove.
  static const AppIcon remove = AppIcon._(
    material: Icons.remove,
    cupertino: CupertinoIcons.minus,
    sfSymbol: 'minus',
  );

  /// Settings.
  static const AppIcon settings = AppIcon._(
    material: Icons.settings_outlined,
    cupertino: CupertinoIcons.gear,
    sfSymbol: 'gearshape',
  );

  /// Search.
  static const AppIcon search = AppIcon._(
    material: Icons.search,
    cupertino: CupertinoIcons.search,
    sfSymbol: 'magnifyingglass',
  );

  /// Clear or close.
  static const AppIcon close = AppIcon._(
    material: Icons.close,
    cupertino: CupertinoIcons.xmark,
    sfSymbol: 'xmark',
  );

  /// Every country, and the globe.
  static const AppIcon globe = AppIcon._(
    material: Icons.public,
    cupertino: CupertinoIcons.globe,
    sfSymbol: 'globe',
  );

  /// The documents of the user.
  static const AppIcon documents = AppIcon._(
    material: Icons.badge,
    cupertino: CupertinoIcons.doc_text_fill,
    sfSymbol: 'person.text.rectangle.fill',
  );

  /// What changes over time.
  static const AppIcon timeline = AppIcon._(
    material: Icons.event_note,
    cupertino: CupertinoIcons.calendar,
    sfSymbol: 'calendar',
  );

  /// What to do next.
  static const AppIcon plan = AppIcon._(
    material: Icons.lightbulb,
    cupertino: CupertinoIcons.lightbulb_fill,
    sfSymbol: 'lightbulb.fill',
  );

  /// What something turns into.
  static const AppIcon becomes = AppIcon._(
    material: Icons.arrow_forward,
    cupertino: CupertinoIcons.arrow_right,
    sfSymbol: 'arrow.right',
  );

  /// The option that is on.
  static const AppIcon check = AppIcon._(
    material: Icons.check,
    cupertino: CupertinoIcons.checkmark_alt,
    sfSymbol: 'checkmark',
  );

  /// A date.
  static const AppIcon calendar = AppIcon._(
    material: Icons.calendar_today_outlined,
    cupertino: CupertinoIcons.calendar,
    sfSymbol: 'calendar',
  );

  /// A passport.
  static const AppIcon passport = AppIcon._(
    material: Icons.menu_book_outlined,
    cupertino: CupertinoIcons.book,
    sfSymbol: 'book.closed',
  );

  /// A visa.
  static const AppIcon visa = AppIcon._(
    material: Icons.approval_outlined,
    cupertino: CupertinoIcons.checkmark_seal,
    sfSymbol: 'checkmark.seal',
  );

  /// A residence permit.
  static const AppIcon permit = AppIcon._(
    material: Icons.badge_outlined,
    cupertino: CupertinoIcons.person_crop_rectangle,
    sfSymbol: 'person.text.rectangle',
  );

  /// Opens outside the app.
  static const AppIcon link = AppIcon._(
    material: Icons.open_in_new,
    cupertino: CupertinoIcons.arrow_up_right_square,
    sfSymbol: 'arrow.up.right.square',
  );

  /// Leads to another page.
  static const AppIcon forward = AppIcon._(
    material: Icons.chevron_right,
    cupertino: CupertinoIcons.chevron_forward,
    sfSymbol: 'chevron.right',
  );

  /// Choose from a list.
  static const AppIcon choose = AppIcon._(
    material: Icons.unfold_more,
    cupertino: CupertinoIcons.chevron_up_chevron_down,
    sfSymbol: 'chevron.up.chevron.down',
  );
}
