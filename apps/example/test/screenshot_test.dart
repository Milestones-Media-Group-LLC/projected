@Tags(['golden'])
library;

import 'package:example/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Generate Gallery Screenshots', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const GalleryApp());
    await tester.pumpAndSettle();

    // M3
    await expectLater(
      find.byType(GalleryApp),
      matchesGoldenFile('screenshots/m3_gallery.png'),
    );

    // Cupertino
    await tester.tap(find.text('Cupertino'));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(GalleryApp),
      matchesGoldenFile('screenshots/cupertino_gallery.png'),
    );

    // Chronos
    await tester.tap(find.text('Chronos'));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(GalleryApp),
      matchesGoldenFile('screenshots/chronos_gallery.png'),
    );
  });
}
