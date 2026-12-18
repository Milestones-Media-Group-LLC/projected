import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:example/galleries/theme_pack_gallery.dart';
import 'package:example/main.dart';
import 'package:projected/projected.dart';
import 'package:projected_chronos/projected_chronos.dart';

void main() {
  testWidgets('Gallery app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const GalleryApp());

    expect(find.text('Buttons'), findsOneWidget);
    expect(find.text('Enabled'), findsWidgets);
  });

  testWidgets(
    'Chronos gallery renders exported components and switches preset & platform modality',
    (WidgetTester tester) async {
      await tester.pumpWidget(const GalleryApp());

      // Verify PlatformTarget toggle in AppBar updates ProjectedPlatformScope.
      final Element initialGalleryContext = tester.element(
        find.text('Buttons'),
      );
      expect(
        ProjectedPlatformScope.of(initialGalleryContext).input,
        InputModality.precisionMouse,
      );

      await tester.tap(find.byTooltip('Input: Mouse'));
      await tester.pumpAndSettle();
      expect(
        ProjectedPlatformScope.of(tester.element(find.text('Buttons'))).input,
        InputModality.touch,
      );

      // Switch to Chronos tab and verify upgraded gallery controls & live preset switcher.
      await tester.tap(find.text('Chronos'));
      await tester.pumpAndSettle();

      expect(find.byType(ChronosButton), findsWidgets);
      expect(find.byType(ChronosIconButton), findsWidgets);
      expect(find.byType(ChronosPanel), findsWidgets);
      expect(find.byType(ChronosBadge), findsWidgets);
      expect(
        find.byType(ChronosSegmentedControl<ChronosTheme>),
        findsOneWidget,
      );
      expect(find.byType(ChronosProgress), findsNWidgets(2));
      expect(find.text('SYS 49204.4 // LCARS FEDERATION'), findsOneWidget);

      expect(
        ChronosThemeScope.of(tester.element(find.byType(ChronosPanel).first)),
        equals(ChronosTokens.lcars),
      );

      await tester.tap(find.text('TOKYO'));
      await tester.pumpAndSettle();

      expect(find.text('SYS 49204.4 // TOKYO NIGHT'), findsOneWidget);
      expect(
        ChronosThemeScope.of(tester.element(find.byType(ChronosPanel).first)),
        equals(ChronosTokens.tokyoNight),
      );
    },
  );

  testWidgets(
    'Packs tab renders custom Neo-Brutalist pack and hot-swaps M3, Cupertino, Chronos, and Forked packs',
    (WidgetTester tester) async {
      await tester.pumpWidget(const GalleryApp());

      await tester.tap(find.text('Packs'));
      await tester.pumpAndSettle();

      Finder inPacks(String text) => find.descendant(
        of: find.byType(ThemePackGallery),
        matching: find.text(text),
      );

      // Initial custom Neo-Brutalist pack is active with extension + custom domain slot.
      expect(inPacks('example.neo_brutalist'), findsOneWidget);
      expect(inPacks('RAW GEOMETRY // 0PX RADIUS'), findsOneWidget);
      expect(
        inPacks('CUSTOM DOMAIN SLOT (neo_brutalist.callout) // IDLE'),
        findsOneWidget,
      );

      await tester.tap(inPacks('PRIMARY'));
      await tester.pumpAndSettle();
      expect(inPacks('ACTIONS & VARIANTS (1)'), findsOneWidget);

      // Hot-swap the exact same widget tree to Material 3.
      await tester.tap(inPacks('Material 3'));
      await tester.pumpAndSettle();
      expect(inPacks('projected.m3'), findsOneWidget);
      expect(inPacks('RAW GEOMETRY // 0PX RADIUS'), findsNothing);
      expect(inPacks('ACTIONS & VARIANTS (1)'), findsOneWidget);

      // Hot-swap to Cupertino.
      await tester.tap(inPacks('Cupertino'));
      await tester.pumpAndSettle();
      expect(inPacks('projected.cupertino'), findsOneWidget);

      // Hot-swap to Chronos.
      await tester.tap(inPacks('Chronos'));
      await tester.pumpAndSettle();
      expect(inPacks('projected.chronos.lcars'), findsOneWidget);

      // Hot-swap to Stadium and exercise lighting presets + interactive sports HUD.
      await tester.tap(inPacks('Stadium'));
      await tester.pumpAndSettle();
      expect(inPacks('projected.stadium'), findsOneWidget);
      expect(inPacks('LIVE'), findsWidgets);
      expect(inPacks('CAM 1'), findsOneWidget);
      expect(inPacks('PGM 2'), findsOneWidget);
      expect(inPacks('HOME'), findsOneWidget);
      expect(inPacks('04:22'), findsOneWidget);
      expect(inPacks('RIVET / DNA OS SPORTS HUD // OFF · RUN'), findsOneWidget);

      await tester.tap(inPacks('Sunlight'));
      await tester.pumpAndSettle();
      expect(
        inPacks('ACTIVE PACK // Stadium · Sunlight Sideline'),
        findsOneWidget,
      );

      await tester.tap(inPacks('Team Brand'));
      await tester.pumpAndSettle();
      expect(
        inPacks('ACTIVE PACK // Stadium · Sunlight Sideline (Team Brand)'),
        findsOneWidget,
      );

      await tester.tap(inPacks('DEF'));
      await tester.tap(inPacks('PASS'));
      await tester.pumpAndSettle();
      expect(
        inPacks('RIVET / DNA OS SPORTS HUD // DEF · PASS'),
        findsOneWidget,
      );

      // Hot-swap to user-customized fork pack and verify button stays interactive.
      await tester.tap(inPacks('Custom Fork'));
      await tester.pumpAndSettle();
      expect(inPacks('example.user_fork.amber_ops'), findsOneWidget);

      await tester.tap(inPacks('PRIMARY'));
      await tester.pumpAndSettle();
      expect(inPacks('ACTIONS & VARIANTS (2)'), findsOneWidget);
    },
  );
}
