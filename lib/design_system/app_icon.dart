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

  /// The globe.
  static const AppIcon globe = AppIcon._(
    material: Icons.public,
    cupertino: CupertinoIcons.globe,
    sfSymbol: 'globe',
  );

  /// The list of countries.
  static const AppIcon places = AppIcon._(
    material: Icons.public,
    // Apple's own icon font has no globe with land on it.
    cupertino: Icons.public,
    sfSymbol: 'globe.americas.fill',
  );

  /// The documents of the user.
  static const AppIcon documents = AppIcon._(
    material: Icons.badge,
    cupertino: CupertinoIcons.person_crop_rectangle_fill,
    sfSymbol: 'person.text.rectangle.fill',
  );

  /// What changes over time.
  static const AppIcon timeline = AppIcon._(
    material: Icons.calendar_month,
    // Apple's own icon font has no filled calendar.
    cupertino: Icons.calendar_month,
    sfSymbol: 'calendar.badge.clock',
  );

  /// Where to go from here.
  static const AppIcon plan = AppIcon._(
    material: Icons.signpost,
    cupertino: Icons.signpost,
    sfSymbol: 'signpost.right.and.left.fill',
  );

  /// The best of several.
  static const AppIcon best = AppIcon._(
    material: Icons.star,
    cupertino: CupertinoIcons.star_fill,
    sfSymbol: 'star.fill',
  );

  /// Not a favorite yet.
  static const AppIcon favorite = AppIcon._(
    material: Icons.star_outline,
    cupertino: CupertinoIcons.star,
    sfSymbol: 'star',
  );

  /// A favorite.
  static const AppIcon favorited = AppIcon._(
    material: Icons.star,
    cupertino: CupertinoIcons.star_fill,
    sfSymbol: 'star.fill',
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

  /// Travel by air.
  static const AppIcon flight = AppIcon._(
    material: Icons.flight,
    cupertino: CupertinoIcons.airplane,
    sfSymbol: 'airplane',
  );

  /// Passing through: changing planes.
  static const AppIcon transit = AppIcon._(
    material: Icons.swap_horiz,
    cupertino: CupertinoIcons.arrow_right_arrow_left,
    sfSymbol: 'arrow.left.arrow.right',
  );

  /// Somebody.
  static const AppIcon person = AppIcon._(
    material: Icons.person,
    cupertino: CupertinoIcons.person_fill,
    sfSymbol: 'person.fill',
  );

  /// Friends, to compare with.
  static const AppIcon friends = AppIcon._(
    material: Icons.people,
    cupertino: CupertinoIcons.person_2_fill,
    sfSymbol: 'person.2.fill',
  );

  /// Send to somebody.
  static const AppIcon share = AppIcon._(
    material: Icons.share,
    cupertino: CupertinoIcons.share,
    sfSymbol: 'square.and.arrow.up',
  );

  /// Remove for good.
  static const AppIcon delete = AppIcon._(
    material: Icons.delete_outline,
    cupertino: CupertinoIcons.delete,
    sfSymbol: 'trash',
  );

  /// Opens outside the app.
  static const AppIcon link = AppIcon._(
    material: Icons.open_in_new,
    cupertino: CupertinoIcons.arrow_up_right_square,
    sfSymbol: 'arrow.up.right.square',
  );

  /// Change something.
  static const AppIcon edit = AppIcon._(
    material: Icons.edit_outlined,
    cupertino: CupertinoIcons.pencil,
    sfSymbol: 'pencil',
  );

  /// Leads to what is above.
  static const AppIcon up = AppIcon._(
    material: Icons.arrow_upward,
    cupertino: CupertinoIcons.arrow_up,
    sfSymbol: 'arrow.up',
  );

  /// What has no tab of its own.
  static const AppIcon more = AppIcon._(
    material: Icons.grid_view_rounded,
    cupertino: CupertinoIcons.square_grid_2x2_fill,
    sfSymbol: 'square.grid.2x2.fill',
  );

  /// Trying things out: the demo mode.
  static const AppIcon demo = AppIcon._(
    material: Icons.science_outlined,
    cupertino: CupertinoIcons.lab_flask,
    sfSymbol: 'flask',
  );

  /// Make a copy.
  static const AppIcon copy = AppIcon._(
    material: Icons.copy_outlined,
    cupertino: CupertinoIcons.doc_on_doc,
    sfSymbol: 'doc.on.doc',
  );

  /// Leads back to the list before.
  static const AppIcon back = AppIcon._(
    material: Icons.arrow_back,
    cupertino: CupertinoIcons.chevron_back,
    sfSymbol: 'chevron.backward',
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

  /// Back to today.
  static const AppIcon today = AppIcon._(
    material: Icons.restart_alt,
    cupertino: CupertinoIcons.arrow_counterclockwise,
    sfSymbol: 'arrow.counterclockwise',
  );
}
