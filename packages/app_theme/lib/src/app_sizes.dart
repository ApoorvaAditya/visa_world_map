import 'package:material_ui/material_ui.dart';

/// Fixed sizes of icons and controls.
///
/// Read it with `context.sizes`. The app registers it in its `ThemeData`;
/// without that, [regular] is used, so a widget can always read it.
@immutable
final class AppSizes extends ThemeExtension<AppSizes> {
  /// Creates the sizes tokens.
  const new({
    required this.iconSm,
    required this.iconMd,
    required this.iconLg,
    required this.iconXl,
    required this.control,
    required this.row,
    required this.avatar,
    required this.textLine,
    required this.titleLine,
    required this.wheel,
    required this.sheetGrip,
    required this.sheetHandleWidth,
    required this.sheetHandleThickness,
    required this.sheetPeek,
  });

  /// The template's default sizes.
  static const AppSizes regular = AppSizes(
    iconSm: 18,
    iconMd: 20,
    iconLg: 22,
    iconXl: 48,
    control: 48,
    row: 52,
    avatar: 40,
    textLine: 14,
    titleLine: 16,
    wheel: 216,
    sheetGrip: 20,
    sheetHandleWidth: 36,
    sheetHandleThickness: 5,
    sheetPeek: 188,
  );

  /// A small icon next to text (a menu tick, a disclosure mark).
  final double iconSm;

  /// An icon at the end of a row, or in a Material menu.
  final double iconMd;

  /// The tick of a chosen row.
  final double iconLg;

  /// The one large icon of a full-screen message.
  final double iconXl;

  /// The smallest side of something that can be touched.
  final double control;

  /// The least height of a row in a grouped list.
  final double row;

  /// A round picture or icon at the start of a list row.
  final double avatar;

  /// A line of body text, where a placeholder stands for one.
  final double textLine;

  /// A line of title text, where a placeholder stands for one.
  final double titleLine;

  /// A picker wheel (as tall as Apple's).
  final double wheel;

  /// The room at the top of a sheet for what it is dragged by.
  final double sheetGrip;

  /// Width of the bar a sheet is dragged by.
  final double sheetHandleWidth;

  /// Thickness of the bar a sheet is dragged by.
  final double sheetHandleThickness;

  /// How high a sheet is when it only peeks in.
  final double sheetPeek;

  @override
  AppSizes copyWith({
    double? iconSm,
    double? iconMd,
    double? iconLg,
    double? iconXl,
    double? control,
    double? row,
    double? avatar,
    double? textLine,
    double? titleLine,
    double? wheel,
    double? sheetGrip,
    double? sheetHandleWidth,
    double? sheetHandleThickness,
    double? sheetPeek,
  }) => AppSizes(
    iconSm: iconSm ?? this.iconSm,
    iconMd: iconMd ?? this.iconMd,
    iconLg: iconLg ?? this.iconLg,
    iconXl: iconXl ?? this.iconXl,
    control: control ?? this.control,
    row: row ?? this.row,
    avatar: avatar ?? this.avatar,
    textLine: textLine ?? this.textLine,
    titleLine: titleLine ?? this.titleLine,
    wheel: wheel ?? this.wheel,
    sheetGrip: sheetGrip ?? this.sheetGrip,
    sheetHandleWidth: sheetHandleWidth ?? this.sheetHandleWidth,
    sheetHandleThickness: sheetHandleThickness ?? this.sheetHandleThickness,
    sheetPeek: sheetPeek ?? this.sheetPeek,
  );

  @override
  AppSizes lerp(covariant AppSizes? other, double progress) {
    if (other == null) return this;
    // Curves that overshoot would extrapolate past either end.
    final t = progress.clamp(0.0, 1.0);
    return AppSizes(
      iconSm: iconSm + (other.iconSm - iconSm) * t,
      iconMd: iconMd + (other.iconMd - iconMd) * t,
      iconLg: iconLg + (other.iconLg - iconLg) * t,
      iconXl: iconXl + (other.iconXl - iconXl) * t,
      control: control + (other.control - control) * t,
      row: row + (other.row - row) * t,
      avatar: avatar + (other.avatar - avatar) * t,
      textLine: textLine + (other.textLine - textLine) * t,
      titleLine: titleLine + (other.titleLine - titleLine) * t,
      wheel: wheel + (other.wheel - wheel) * t,
      sheetGrip: sheetGrip + (other.sheetGrip - sheetGrip) * t,
      sheetHandleWidth:
          sheetHandleWidth + (other.sheetHandleWidth - sheetHandleWidth) * t,
      sheetHandleThickness:
          sheetHandleThickness +
          (other.sheetHandleThickness - sheetHandleThickness) * t,
      sheetPeek: sheetPeek + (other.sheetPeek - sheetPeek) * t,
    );
  }
}
