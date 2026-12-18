import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projected_m3/projected_m3.dart';

void main() {
  testWidgets('showM3Dialog and showM3SideSheet open and close cleanly', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => Column(
              children: [
                M3Button.filled(
                  onPressed: () {
                    showM3Dialog<void>(
                      context: context,
                      builder: (dialogContext) => M3Dialog(
                        title: const Text('Dialog Title'),
                        content: const Text('Dialog Body'),
                        actions: [
                          M3Button.text(
                            onPressed: () => Navigator.of(dialogContext).pop(),
                            child: const Text('Dismiss Dialog'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: const Text('Show Dialog'),
                ),
                M3Button.tonal(
                  onPressed: () {
                    showM3SideSheet<void>(
                      context: context,
                      builder: (sheetContext) => M3SideSheet(
                        title: const Text('Sheet Title'),
                        footer: M3Button.filled(
                          onPressed: () => Navigator.of(sheetContext).pop(),
                          child: const Text('Dismiss Sheet'),
                        ),
                        child: const Text('Sheet Body'),
                      ),
                    );
                  },
                  child: const Text('Show Side Sheet'),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Dialog'));
    await tester.pumpAndSettle();
    expect(find.text('Dialog Title'), findsOneWidget);

    await tester.tap(find.text('Dismiss Dialog'));
    await tester.pumpAndSettle();
    expect(find.text('Dialog Title'), findsNothing);

    await tester.tap(find.text('Show Side Sheet'));
    await tester.pumpAndSettle();
    expect(find.text('Sheet Title'), findsOneWidget);

    await tester.tap(find.text('Dismiss Sheet'));
    await tester.pumpAndSettle();
    expect(find.text('Sheet Title'), findsNothing);
  });
}
