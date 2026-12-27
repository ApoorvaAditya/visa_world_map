import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';

/// The flag of a place, for decoration: the name always stands next to it.
class PlaceFlag extends StatelessWidget {
  /// Creates the flag of [place].
  const new(this.place, {this.size = 28, super.key});

  /// Whose flag.
  final Place place;

  /// Height in logical pixels. It does not grow with the text size.
  final double size;

  /// The emoji for a two-letter [country] code.
  static String emojiOf(String country) => String.fromCharCodes([
    for (final letter in country.codeUnits) 0x1F1E6 + letter - 0x41,
  ]);

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox(
      width: size * 1.3,
      child: Center(
        child: switch (place.flag) {
          Some(value: final country) => Text(
            emojiOf(country),
            textScaler: TextScaler.noScaling,
            style: TextStyle(fontSize: size, height: 1),
          ),
          None() => Icon(AppIcons.globe.of(context), size: size * 0.8),
        },
      ),
    ),
  );
}
