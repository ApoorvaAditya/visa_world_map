import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// A small picture of [document]: a passport with a globe on its cover, a
/// visa like a stamp (with two arrows for a transit visa), a permit like a
/// card with a face. No icon font has a passport.
class DocumentIcon extends StatelessWidget {
  /// Creates the picture.
  const new(this.document, {this.size, super.key});

  /// Which kind of document to show.
  final TravelDocument document;

  /// How wide and high it is, if smaller than it is drawn.
  final double? size;

  @override
  Widget build(BuildContext context) {
    final picture = SizedBox.square(
      dimension: 36,
      // They are not equally wide, and stand at the end of a row.
      child: Align(
        alignment: AlignmentDirectional.centerEnd,
        child: switch (document) {
          Passport() => const _Cover(),
          Visa() => const _Stamp(AppIcons.flight),
          TransitVisa() => const _Stamp(AppIcons.transit),
          ResidencePermit() || PermanentResidence() => const _Card(),
        },
      ),
    );
    return ExcludeSemantics(
      child: switch (size) {
        null => picture,
        final size => SizedBox.square(
          dimension: size,
          child: FittedBox(child: picture),
        ),
      },
    );
  }
}

class _Cover extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      width: 25,
      height: 33,
      decoration: BoxDecoration(
        color: scheme.onSurfaceVariant,
        // The back of the book is on one side.
        borderRadius: const BorderRadiusDirectional.horizontal(
          start: Radius.circular(2),
          end: Radius.circular(5),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 3,
        children: [
          Icon(
            AppIcons.globe.of(context),
            size: 16,
            color: scheme.surfaceContainerHigh,
          ),
          _Line(width: 11, color: scheme.surfaceContainerHigh),
        ],
      ),
    );
  }
}

class _Stamp extends StatelessWidget {
  const new(this.icon);

  final AppIcon icon;

  @override
  Widget build(BuildContext context) {
    final color = context.colorScheme.onSurfaceVariant;
    return Transform.rotate(
      angle: -pi / 15,
      child: Container(
        width: 34,
        height: 25,
        decoration: BoxDecoration(
          border: Border.all(color: color, width: 2),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Icon(icon.of(context), size: 16, color: color),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final ink = scheme.surfaceContainerHigh;
    return Container(
      width: 35,
      height: 25,
      decoration: BoxDecoration(
        color: scheme.onSurfaceVariant,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 2,
        children: [
          Icon(AppIcons.person.of(context), size: 14, color: ink),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 3,
            children: [
              _Line(width: 11, color: ink),
              _Line(width: 11, color: ink),
              _Line(width: 7, color: ink),
            ],
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const new({required this.width, required this.color});

  final double width;
  final Color color;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(1),
    ),
    child: SizedBox(width: width, height: 2),
  );
}
