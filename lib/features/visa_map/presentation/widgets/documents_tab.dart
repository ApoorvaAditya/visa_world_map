import 'package:flutter/rendering.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/document_icon.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/passport_button.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/map_colors.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The user's passports, visas and permits, in two stacks like cards in a
/// wallet: those that count, and below them those that have expired. The
/// most important card of each stack lies in front. A sliver.
class DocumentsTab extends StatelessWidget {
  /// Creates the tab.
  const new({required this.view, super.key});

  /// What the map shows.
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hasPassport = view.documents.any((d) => d is Passport);
    final ordered = view.documents.inOrder;
    final expired = [
      for (final document in ordered)
        if (document.hasExpiredOn(view.today)) document,
    ];
    final valid = [
      for (final document in ordered)
        if (!document.hasExpiredOn(view.today)) document,
    ];
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
      sliver: SliverList.list(
        children: [
          if (view.documents.isEmpty)
            Padding(
              padding: EdgeInsets.only(bottom: context.spacing.md),
              child: Text(l10n.documentsEmpty, textAlign: TextAlign.center),
            ),
          if (valid.isNotEmpty)
            _Stack(title: l10n.documentsValid, documents: valid, view: view),
          if (expired.isNotEmpty)
            _Stack(
              title: l10n.documentsExpired,
              documents: expired,
              view: view,
            ),
          if (!hasPassport) PassportButton(view: view),
        ],
      ),
    );
  }
}

/// A title, and the [documents] stacked: the first in front, the others
/// peeking out above it.
class _Stack extends StatelessWidget {
  const new({required this.title, required this.documents, required this.view});

  final String title;

  /// Not empty.
  final List<TravelDocument> documents;
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final caption = context.textTheme.titleMedium?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    // Like cards in a wallet, each goes on behind the next one, past its
    // round corners, so that its own bottom is never seen.
    final behind = context.mapTokens.tuckedCard + context.mapTokens.roundedCard;
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              context.spacing.sm,
              0,
              context.spacing.sm,
              context.spacing.sm,
            ),
            child: Semantics(
              header: true,
              child: Row(
                children: [
                  Expanded(child: Text(title, style: caption)),
                  Text(context.l10n.number(documents.length), style: caption),
                ],
              ),
            ),
          ),
          for (final (index, document) in documents.skip(1).indexed)
            _Tucked(
              by: behind,
              child: _Peek(
                document: document,
                catalog: view.catalog,
                today: view.today,
                room: behind,
                isOverAnother: index > 0,
              ),
            ),
          DocumentCard(
            document: documents.first,
            catalog: view.catalog,
            today: view.today,
            isOverAnother: documents.length > 1,
          ),
        ],
      ),
    );
  }
}

/// Lays [child] out [by] pixels shorter than it is, so that what comes next
/// covers its bottom.
class _Tucked extends SingleChildRenderObjectWidget {
  const new({required this.by, required super.child});

  /// How much of the card the next one covers.
  final double by;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderTucked(by);

  @override
  void updateRenderObject(BuildContext context, _RenderTucked renderObject) =>
      renderObject
        ..by = by
        ..markNeedsLayout();
}

class _RenderTucked extends RenderProxyBox {
  new(this.by);

  /// How much of the card the next one covers.
  double by;

  @override
  void performLayout() {
    final child = this.child!
      ..layout(constraints.loosen(), parentUsesSize: true);
    size = constraints.constrain(
      Size(
        child.size.width,
        (child.size.height - by).clamp(0, double.infinity),
      ),
    );
  }
}

/// How much of it is left.
extension on TravelDocument {
  /// From 1 down to 0 on [today]; `null` when it never ends.
  double? shareLeftOn(CalendarDate today) => switch (this) {
    Passport(:final validity) ||
    Visa(:final validity) ||
    ResidencePermit(:final validity) => validity.shareLeftOn(today),
    PermanentResidence() => null,
  };
}

/// The colour of a bar with [share] left.
Color _leftColor(BuildContext context, double share) => switch (share) {
  <= 0.10 => MapColors.almostExpired,
  < 0.25 => MapColors.expiring,
  _ => context.colorScheme.primary,
};

/// The top edge of a card in the stack, behind the one in front: where it is
/// from, what it is, and how long it lasts.
class _Peek extends StatelessWidget {
  const new({
    required this.document,
    required this.catalog,
    required this.today,
    required this.room,
    required this.isOverAnother,
  });

  final TravelDocument document;
  final VisaCatalog catalog;
  final CalendarDate today;

  /// What the next card covers at the bottom.
  final double room;

  /// Whether it lies over another card, and so casts a shadow on it.
  final bool isOverAnother;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final flag = catalog.places[document.issuer];
    final share = document.shareLeftOn(today);
    final style = context.textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final trailing = switch ((document.expiry, share)) {
      (Some(value: final last), _) when last.isBefore(today) => Text(
        l10n.expiredOn(last.label(l10n)),
        style: style,
        textAlign: TextAlign.end,
      ),
      (Some(value: final last), final share?) => Text(
        today.timeUntil(last).left(l10n),
        semanticsLabel: today.timeUntil(last).leftInWords(l10n),
        style: style?.copyWith(
          fontWeight: FontWeight.w600,
          color: share < 0.25 ? scheme.error : scheme.onSurface,
        ),
        textAlign: TextAlign.end,
      ),
      _ => Text(l10n.noExpiry, style: style, textAlign: TextAlign.end),
    };
    return _Face(
      onTap: () => _open(context, document),
      color: scheme.surfaceContainer,
      isTucked: true,
      isOverAnother: isOverAnother,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          context.spacing.md + 4,
          context.spacing.md,
          context.spacing.md + 4,
          context.spacing.md + room,
        ),
        child: Row(
          spacing: context.spacing.md,
          children: [
            if (flag != null)
              PlaceFlag(flag, size: context.mapTokens.flagSmall),
            Expanded(
              child: Text(
                context.placeNames.nameOf(document.issuer).toUpperCase(),
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: context.mapTokens.capsTracking,
                ),
                semanticsLabel:
                    '${context.placeNames.nameOf(document.issuer)}, '
                    '${document.kind(l10n)}',
              ),
            ),
            Flexible(child: trailing),
            DocumentIcon(document, size: context.mapTokens.flagSmall),
          ],
        ),
      ),
    );
  }
}

/// The card in front of a stack.
class DocumentCard extends StatelessWidget {
  /// Creates the card.
  const new({
    required this.document,
    required this.catalog,
    required this.today,
    this.isOverAnother = false,
    super.key,
  });

  /// The document.
  final TravelDocument document;

  /// Knows its country, and whether there are rules for it.
  final VisaCatalog catalog;

  /// The first day that counts.
  final CalendarDate today;

  /// Whether it lies over other cards, and so casts a shadow on them.
  final bool isOverAnother;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final flag = catalog.places[document.issuer];
    final share = document.shareLeftOn(today);
    final hasExpired = document.hasExpiredOn(today);
    // Only a passport can lack rules.
    final hasRules = switch (document) {
      Passport() => catalog.passports.containsKey(document.issuer),
      Visa() || ResidencePermit() || PermanentResidence() => true,
    };
    final small = context.textTheme.bodyMedium?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final name = context.placeNames.nameOf(document.issuer);
    return _Face(
      onTap: () => _open(context, document),
      color: hasExpired ? scheme.surfaceContainer : scheme.surfaceContainerHigh,
      isOverAnother: isOverAnother,
      gradient: hasExpired
          ? null
          : LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: [
                scheme.surfaceContainerHighest,
                scheme.surfaceContainerHigh,
              ],
            ),
      child: Padding(
        padding: EdgeInsets.all(context.spacing.md + 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (flag != null)
                  PlaceFlag(flag, size: context.mapTokens.flagHero),
                const Spacer(),
                // What kind of document it is, also once it has expired.
                DocumentIcon(document),
              ],
            ),
            SizedBox(height: context.spacing.sm),
            // An expired card says only where it is from and when it ended.
            if (!hasExpired)
              Text(
                document.kind(l10n),
                style: context.textTheme.bodyLarge?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            Text(
              name.toUpperCase(),
              semanticsLabel: hasExpired
                  ? '$name, ${document.kind(l10n)}'
                  : name,
              style: context.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: context.mapTokens.headlineCapsTracking,
                color: hasExpired ? scheme.onSurfaceVariant : scheme.onSurface,
              ),
            ),
            if (!hasExpired)
              if ([?document.detail(l10n), if (!hasRules) l10n.passportNoData]
                  case final details when details.isNotEmpty)
                Text(
                  details.join(', '),
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
            SizedBox(height: context.spacing.sm),
            switch (document.expiry) {
              None() => Text(l10n.noExpiry, style: small),
              Some(value: final last) when hasExpired => Text(
                l10n.expiredOn(last.label(l10n)),
                style: small?.copyWith(
                  color: scheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Some(value: final last) => Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: context.spacing.sm,
                runSpacing: context.spacing.xs,
                children: [
                  Text(l10n.validUntil(last.label(l10n)), style: small),
                  Text(
                    today.timeUntil(last).left(l10n),
                    semanticsLabel: today.timeUntil(last).leftInWords(l10n),
                    style: small?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            },
            if (share case final share? when !hasExpired) ...[
              SizedBox(height: context.spacing.sm),
              _TimeLeftBar(share: share),
            ],
          ],
        ),
      ),
    );
  }
}

/// Opens the page of [document], with the globe in sight.
void _open(BuildContext context, TravelDocument document) {
  uncoverGlobe(context);
  DocumentRoute(id: document.id.value).push<void>(context).ignore();
}

/// The face of a card, which opens its page.
class _Face extends StatelessWidget {
  const new({
    required this.onTap,
    required this.color,
    required this.child,
    this.gradient,
    this.isTucked = false,
    this.isOverAnother = false,
  });

  final VoidCallback onTap;
  final Color color;
  final Gradient? gradient;
  final Widget child;

  /// Whether its bottom goes on behind the next card, and so is not round.
  final bool isTucked;

  /// Whether it lies over another card and casts a light shadow up on it.
  final bool isOverAnother;

  @override
  Widget build(BuildContext context) {
    final tokens = context.mapTokens;
    final corner = Radius.circular(tokens.roundedCard);
    final shape = RoundedSuperellipseBorder(
      borderRadius: isTucked
          ? BorderRadius.vertical(top: corner)
          : BorderRadius.all(corner),
      side: BorderSide(color: context.colorScheme.outlineVariant),
    );
    final face = Material(
      color: color,
      shape: shape,
      elevation: tokens.documentElevation,
      shadowColor: context.colorScheme.shadow,
      clipBehavior: Clip.antiAlias,
      child: Ink(
        decoration: ShapeDecoration(gradient: gradient, shape: shape),
        child: InkWell(onTap: onTap, child: child),
      ),
    );
    return MergeSemantics(
      child: Semantics(
        button: true,
        child: isOverAnother
            ? DecoratedBox(
                decoration: ShapeDecoration(
                  shape: shape,
                  shadows: [
                    BoxShadow(
                      color: context.colorScheme.shadow.withValues(
                        alpha: tokens.stackShadowOpacity,
                      ),
                      blurRadius: tokens.stackShadowBlur,
                      offset: Offset(0, -tokens.stackShadowLift),
                    ),
                  ],
                ),
                child: face,
              )
            : face,
      ),
    );
  }
}

/// How much of a document is left, as a bar along the bottom of its card.
class _TimeLeftBar extends StatelessWidget {
  const new({required this.share});

  final double share;

  @override
  Widget build(BuildContext context) {
    final tokens = context.mapTokens;
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(tokens.timeLeftBar / 2),
        child: LinearProgressIndicator(
          // The last days stay visible, not a dot.
          // not-a-token: a share of the bar, not a size
          value: share.clamp(0.02, 1),
          minHeight: tokens.timeLeftBar,
          backgroundColor: context.colorScheme.onSurface.withValues(
            alpha: tokens.timeLeftTrackOpacity,
          ),
          color: _leftColor(context, share),
        ),
      ),
    );
  }
}
