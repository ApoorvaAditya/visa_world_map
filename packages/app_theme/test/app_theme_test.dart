import 'package:app_theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('AppSpacing', () {
    const a = AppSpacing.regular;
    const b = AppSpacing(
      xxs: 4,
      xs: 8,
      sm: 16,
      smPlus: 24,
      md: 32,
      lg: 48,
      xl: 64,
    );

    test('copyWith keeps what is not given and replaces what is', () {
      final same = a.copyWith();
      expect(same.xxs, a.xxs);
      expect(same.xs, a.xs);
      expect(same.sm, a.sm);
      expect(same.smPlus, a.smPlus);
      expect(same.md, a.md);
      expect(same.lg, a.lg);
      expect(same.xl, a.xl);
      final changed = a.copyWith(
        xxs: b.xxs,
        xs: b.xs,
        sm: b.sm,
        smPlus: b.smPlus,
        md: b.md,
        lg: b.lg,
        xl: b.xl,
      );
      expect(changed.xxs, b.xxs);
      expect(changed.xs, b.xs);
      expect(changed.sm, b.sm);
      expect(changed.smPlus, b.smPlus);
      expect(changed.md, b.md);
      expect(changed.lg, b.lg);
      expect(changed.xl, b.xl);
    });

    test('lerp', () {
      expect(a.lerp(null, 0.5), same(a));
      final half = a.lerp(b, 0.5);
      expect(half.xxs, closeTo(2 * 1.5, 1e-9));
      expect(half.xs, closeTo(4 * 1.5, 1e-9));
      expect(half.sm, closeTo(8 * 1.5, 1e-9));
      expect(half.smPlus, closeTo(12 * 1.5, 1e-9));
      expect(half.md, closeTo(16 * 1.5, 1e-9));
      expect(half.lg, closeTo(24 * 1.5, 1e-9));
      expect(half.xl, closeTo(32 * 1.5, 1e-9));
      // Overshooting curves are clamped to the two ends.
      expect(a.lerp(b, 2).xxs, b.xxs);
      expect(a.lerp(b, -1).xxs, a.xxs);
    });
  });

  group('AppRadii', () {
    const a = AppRadii.regular;
    const b = AppRadii(xs: 8, sm: 16, card: 52, sheet: 56);

    test('copyWith keeps what is not given and replaces what is', () {
      final same = a.copyWith();
      expect(same.xs, a.xs);
      expect(same.sm, a.sm);
      expect(same.card, a.card);
      expect(same.sheet, a.sheet);
      final changed = a.copyWith(
        xs: b.xs,
        sm: b.sm,
        card: b.card,
        sheet: b.sheet,
      );
      expect(changed.xs, b.xs);
      expect(changed.sm, b.sm);
      expect(changed.card, b.card);
      expect(changed.sheet, b.sheet);
    });

    test('lerp', () {
      expect(a.lerp(null, 0.5), same(a));
      final half = a.lerp(b, 0.5);
      expect(half.xs, closeTo(4 * 1.5, 1e-9));
      expect(half.sm, closeTo(8 * 1.5, 1e-9));
      expect(half.card, closeTo(26 * 1.5, 1e-9));
      expect(half.sheet, closeTo(28 * 1.5, 1e-9));
      // Overshooting curves are clamped to the two ends.
      expect(a.lerp(b, 2).xs, b.xs);
      expect(a.lerp(b, -1).xs, a.xs);
    });
  });

  group('AppSizes', () {
    const a = AppSizes.regular;
    const b = AppSizes(
      iconSm: 36,
      iconMd: 40,
      iconLg: 44,
      iconXl: 96,
      control: 96,
      row: 104,
      avatar: 80,
      textLine: 28,
      titleLine: 32,
      wheel: 432,
      sheetGrip: 40,
      sheetHandleWidth: 72,
      sheetHandleThickness: 10,
      sheetPeek: 376,
    );

    test('copyWith keeps what is not given and replaces what is', () {
      final same = a.copyWith();
      expect(same.iconSm, a.iconSm);
      expect(same.iconMd, a.iconMd);
      expect(same.iconLg, a.iconLg);
      expect(same.iconXl, a.iconXl);
      expect(same.control, a.control);
      expect(same.row, a.row);
      expect(same.avatar, a.avatar);
      expect(same.textLine, a.textLine);
      expect(same.titleLine, a.titleLine);
      expect(same.wheel, a.wheel);
      expect(same.sheetGrip, a.sheetGrip);
      expect(same.sheetHandleWidth, a.sheetHandleWidth);
      expect(same.sheetHandleThickness, a.sheetHandleThickness);
      expect(same.sheetPeek, a.sheetPeek);
      final changed = a.copyWith(
        iconSm: b.iconSm,
        iconMd: b.iconMd,
        iconLg: b.iconLg,
        iconXl: b.iconXl,
        control: b.control,
        row: b.row,
        avatar: b.avatar,
        textLine: b.textLine,
        titleLine: b.titleLine,
        wheel: b.wheel,
        sheetGrip: b.sheetGrip,
        sheetHandleWidth: b.sheetHandleWidth,
        sheetHandleThickness: b.sheetHandleThickness,
        sheetPeek: b.sheetPeek,
      );
      expect(changed.iconSm, b.iconSm);
      expect(changed.iconMd, b.iconMd);
      expect(changed.iconLg, b.iconLg);
      expect(changed.iconXl, b.iconXl);
      expect(changed.control, b.control);
      expect(changed.row, b.row);
      expect(changed.avatar, b.avatar);
      expect(changed.textLine, b.textLine);
      expect(changed.titleLine, b.titleLine);
      expect(changed.wheel, b.wheel);
      expect(changed.sheetGrip, b.sheetGrip);
      expect(changed.sheetHandleWidth, b.sheetHandleWidth);
      expect(changed.sheetHandleThickness, b.sheetHandleThickness);
      expect(changed.sheetPeek, b.sheetPeek);
    });

    test('lerp', () {
      expect(a.lerp(null, 0.5), same(a));
      final half = a.lerp(b, 0.5);
      expect(half.iconSm, closeTo(18 * 1.5, 1e-9));
      expect(half.iconMd, closeTo(20 * 1.5, 1e-9));
      expect(half.iconLg, closeTo(22 * 1.5, 1e-9));
      expect(half.iconXl, closeTo(48 * 1.5, 1e-9));
      expect(half.control, closeTo(48 * 1.5, 1e-9));
      expect(half.row, closeTo(52 * 1.5, 1e-9));
      expect(half.avatar, closeTo(40 * 1.5, 1e-9));
      expect(half.textLine, closeTo(14 * 1.5, 1e-9));
      expect(half.titleLine, closeTo(16 * 1.5, 1e-9));
      expect(half.wheel, closeTo(216 * 1.5, 1e-9));
      expect(half.sheetGrip, closeTo(20 * 1.5, 1e-9));
      expect(half.sheetHandleWidth, closeTo(36 * 1.5, 1e-9));
      expect(half.sheetHandleThickness, closeTo(5 * 1.5, 1e-9));
      expect(half.sheetPeek, closeTo(188 * 1.5, 1e-9));
      // Overshooting curves are clamped to the two ends.
      expect(a.lerp(b, 2).iconSm, b.iconSm);
      expect(a.lerp(b, -1).iconSm, a.iconSm);
    });
  });

  group('AppStrokes', () {
    const a = AppStrokes.regular;
    const b = AppStrokes(hairline: 1, divider: 2);

    test('copyWith keeps what is not given and replaces what is', () {
      final same = a.copyWith();
      expect(same.hairline, a.hairline);
      expect(same.divider, a.divider);
      final changed = a.copyWith(hairline: b.hairline, divider: b.divider);
      expect(changed.hairline, b.hairline);
      expect(changed.divider, b.divider);
    });

    test('lerp', () {
      expect(a.lerp(null, 0.5), same(a));
      final half = a.lerp(b, 0.5);
      expect(half.hairline, closeTo(0.5 * 1.5, 1e-9));
      expect(half.divider, closeTo(1 * 1.5, 1e-9));
      // Overshooting curves are clamped to the two ends.
      expect(a.lerp(b, 2).hairline, b.hairline);
      expect(a.lerp(b, -1).hairline, a.hairline);
    });
  });

  group('AppOpacities', () {
    const a = AppOpacities.regular;
    const b = AppOpacities(
      scrim: 1,
      hover: 0.2,
      placeholder: 0.2,
      placeholderShine: 0.08,
    );

    test('copyWith keeps what is not given and replaces what is', () {
      final same = a.copyWith();
      expect(same.scrim, a.scrim);
      expect(same.hover, a.hover);
      expect(same.placeholder, a.placeholder);
      expect(same.placeholderShine, a.placeholderShine);
      final changed = a.copyWith(
        scrim: b.scrim,
        hover: b.hover,
        placeholder: b.placeholder,
        placeholderShine: b.placeholderShine,
      );
      expect(changed.scrim, b.scrim);
      expect(changed.hover, b.hover);
      expect(changed.placeholder, b.placeholder);
      expect(changed.placeholderShine, b.placeholderShine);
    });

    test('lerp', () {
      expect(a.lerp(null, 0.5), same(a));
      final half = a.lerp(b, 0.5);
      expect(half.scrim, closeTo(0.5 * 1.5, 1e-9));
      expect(half.hover, closeTo(0.1 * 1.5, 1e-9));
      expect(half.placeholder, closeTo(0.1 * 1.5, 1e-9));
      expect(half.placeholderShine, closeTo(0.04 * 1.5, 1e-9));
      // Overshooting curves are clamped to the two ends.
      expect(a.lerp(b, 2).scrim, b.scrim);
      expect(a.lerp(b, -1).scrim, a.scrim);
    });
  });

  group('AppMotion', () {
    const a = AppMotion.regular;
    const b = AppMotion(
      sheet: Duration(milliseconds: 840),
      shimmer: Duration(milliseconds: 3000),
      flip: Duration(milliseconds: 440),
      flipStagger: Duration(milliseconds: 60),
    );

    test('copyWith keeps what is not given and replaces what is', () {
      final same = a.copyWith();
      expect(same.sheet, a.sheet);
      expect(same.shimmer, a.shimmer);
      expect(same.flip, a.flip);
      expect(same.flipStagger, a.flipStagger);
      final changed = a.copyWith(
        sheet: b.sheet,
        shimmer: b.shimmer,
        flip: b.flip,
        flipStagger: b.flipStagger,
      );
      expect(changed.sheet, b.sheet);
      expect(changed.shimmer, b.shimmer);
      expect(changed.flip, b.flip);
      expect(changed.flipStagger, b.flipStagger);
    });

    test('lerp', () {
      expect(a.lerp(null, 0.5), same(a));
      expect(a.lerp(b, 0.4), same(a));
      expect(a.lerp(b, 0.5), same(b));
    });
  });

  group('AppLayout', () {
    const a = AppLayout.regular;
    const b = AppLayout(
      readableWidth: 1440,
      minPaneWidth: 560,
      sheetAsideWidth: 864,
    );

    test('copyWith keeps what is not given and replaces what is', () {
      final same = a.copyWith();
      expect(same.readableWidth, a.readableWidth);
      expect(same.minPaneWidth, a.minPaneWidth);
      expect(same.sheetAsideWidth, a.sheetAsideWidth);
      final changed = a.copyWith(
        readableWidth: b.readableWidth,
        minPaneWidth: b.minPaneWidth,
        sheetAsideWidth: b.sheetAsideWidth,
      );
      expect(changed.readableWidth, b.readableWidth);
      expect(changed.minPaneWidth, b.minPaneWidth);
      expect(changed.sheetAsideWidth, b.sheetAsideWidth);
    });

    test('lerp', () {
      expect(a.lerp(null, 0.5), same(a));
      final half = a.lerp(b, 0.5);
      expect(half.readableWidth, closeTo(720 * 1.5, 1e-9));
      expect(half.minPaneWidth, closeTo(280 * 1.5, 1e-9));
      expect(half.sheetAsideWidth, closeTo(432 * 1.5, 1e-9));
      // Overshooting curves are clamped to the two ends.
      expect(a.lerp(b, 2).readableWidth, b.readableWidth);
      expect(a.lerp(b, -1).readableWidth, a.readableWidth);
    });
  });

  group('context', () {
    Future<BuildContext> pump(WidgetTester tester, ThemeData theme) async {
      late BuildContext captured;
      await tester.pumpWidget(
        Theme(
          data: theme,
          child: Builder(
            builder: (context) {
              captured = context;
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      return captured;
    }

    testWidgets('reads the tokens the theme has', (tester) async {
      const spacing = AppSpacing(
        xxs: 1,
        xs: 2,
        sm: 3,
        smPlus: 4,
        md: 5,
        lg: 6,
        xl: 7,
      );
      final context = await pump(
        tester,
        ThemeData(extensions: const [...appDesignTokens, spacing]),
      );
      expect(context.spacing, same(spacing));
      expect(context.radii, same(AppRadii.regular));
      expect(context.sizes, same(AppSizes.regular));
      expect(context.strokes, same(AppStrokes.regular));
      expect(context.opacities, same(AppOpacities.regular));
      expect(context.motion, same(AppMotion.regular));
      expect(context.layout, same(AppLayout.regular));
    });

    testWidgets('falls back to the defaults', (tester) async {
      final context = await pump(tester, ThemeData());
      expect(context.spacing, same(AppSpacing.regular));
      expect(context.radii, same(AppRadii.regular));
      expect(context.sizes, same(AppSizes.regular));
      expect(context.strokes, same(AppStrokes.regular));
      expect(context.opacities, same(AppOpacities.regular));
      expect(context.motion, same(AppMotion.regular));
      expect(context.layout, same(AppLayout.regular));
    });
  });

  test('a scale that is negative, NaN or out of order cannot be built', () {
    AppSpacing spacing(double xs, double sm) =>
        AppSpacing(xxs: 2, xs: xs, sm: sm, smPlus: 12, md: 16, lg: 24, xl: 32);
    expect(() => spacing(-1, 8), throwsA(isA<AssertionError>()));
    expect(() => spacing(double.nan, 8), throwsA(isA<AssertionError>()));
    expect(() => spacing(8, 4), throwsA(isA<AssertionError>()));
    expect(
      () => AppRadii(xs: -1, sm: 8, card: 26, sheet: 28),
      throwsA(isA<AssertionError>()),
    );
    expect(
      () => AppStrokes(hairline: 0, divider: 1),
      throwsA(isA<AssertionError>()),
    );
  });

  test('every token set is registered once', () {
    expect(
      appDesignTokens.map((t) => t.type).toSet(),
      hasLength(appDesignTokens.length),
    );
    expect(appDesignTokens, hasLength(7));
  });
}
