import 'package:flutter_test/flutter_test.dart';

import 'package:example/main.dart';

void main() {
  testWidgets('Gallery app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const GalleryApp());

    // Verify that our gallery has buttons
    expect(find.text('Buttons'), findsOneWidget);
    expect(find.text('Enabled'), findsWidgets);
  });
}
