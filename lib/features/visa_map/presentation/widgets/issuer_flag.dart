import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/value_objects/flag_code.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';

/// The flag of a country or a zone that issues visas, for decoration.
class IssuerFlag extends StatelessWidget {
  /// Creates the flag of [issuer].
  const new(this.issuer, {required this.catalog, this.size, super.key});

  /// Whose flag.
  final Issuer issuer;

  /// Knows the flags of countries.
  final VisaCatalog catalog;

  /// Height in logical pixels, `context.mapTokens.flag` when not given.
  final double? size;

  @override
  Widget build(BuildContext context) => Flag(switch (issuer) {
    IssuerCountry(:final code) => Option.fromNullable(
      catalog.places[code],
    ).flatMap((place) => place.flag),
    IssuerZone(zone: Zone.schengen || Zone.eu) => FlagCode.create('EU'),
    IssuerZone(zone: Zone.gcc) => const None(),
  }, size: size);
}
