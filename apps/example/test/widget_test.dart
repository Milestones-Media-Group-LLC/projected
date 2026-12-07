import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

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
}
