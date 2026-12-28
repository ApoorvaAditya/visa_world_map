import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/domain/value_objects/flag_code.dart';

/// The flag of a place, for decoration: the name always stands next to it.
class PlaceFlag extends StatelessWidget {
  /// Creates the flag of [place].
  const new(this.place, {this.size = 28, super.key});

  /// Whose flag.
  final Place place;

  /// Height in logical pixels. It does not grow with the text size.
  final double size;

  @override
  Widget build(BuildContext context) => Flag(place.flag, size: size);
}

/// A flag, for decoration. A globe stands in for one that does not exist.
class Flag extends StatelessWidget {
  /// Creates the flag.
  const new(this.flag, {this.size = 28, super.key});

  /// Which flag.
  final Option<FlagCode> flag;

  /// Height in logical pixels. It does not grow with the text size.
  final double size;

  /// Where the picture of the flag with this [code] is.
  static String pictureOf(String code) => 'assets/flags/$code.png';

  /// How wide a flag of this [size] is.
  static double widthOf(double size) => size * 1.3;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox(
      width: widthOf(size),
      child: Center(
        child: switch (flag) {
          Some(value: final flag) => flag.show(
            emoji: (text) => Text(
              text,
              textScaler: TextScaler.noScaling,
              style: TextStyle(fontSize: size, height: 1),
            ),
            // As wide as the emoji next to it.
            picture: (code) => ClipRRect(
              borderRadius: BorderRadius.circular(size * 0.07),
              child: Image.asset(pictureOf(code), width: size * 0.9),
            ),
          ),
          None() => Icon(AppIcons.globe.of(context), size: size * 0.8),
        },
      ),
    ),
  );
}
