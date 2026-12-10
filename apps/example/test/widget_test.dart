import 'package:flutter_test/flutter_test.dart';

import 'package:example/main.dart';

void main() {
  testWidgets('Gallery app opens modals and side sheets across all tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GalleryApp());

    // Material 3 gallery: Modal and Side Sheet
    expect(find.text('Buttons'), findsOneWidget);
    await tester.tap(find.text('Open Modal'));
    await tester.pumpAndSettle();
    expect(find.text('Projected M3 Dialog'), findsOneWidget);
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(find.text('Status: Confirmed modal'), findsOneWidget);

    await tester.tap(find.text('Side Sheet').first);
    await tester.pumpAndSettle();
    expect(find.text('M3 Side Sheet'), findsOneWidget);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Status: Saved side sheet'), findsOneWidget);

    // Cupertino gallery: Modal
    await tester.tap(find.text('Cupertino'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open Modal').last);
    await tester.pumpAndSettle();
    expect(find.text('Cupertino Modal'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Status: Confirmed Cupertino modal'), findsOneWidget);

    // Chronos gallery: Switch theme and open modal
    await tester.tap(find.text('Chronos'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('TOKYO'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OPEN MODAL'));
    await tester.pumpAndSettle();
    expect(find.text('TELEMETRY MODAL'), findsOneWidget);
    await tester.tap(find.text('ACKNOWLEDGE'));
    await tester.pumpAndSettle();
    expect(find.text('TELEMETRY MODAL'), findsNothing);
  });
}
