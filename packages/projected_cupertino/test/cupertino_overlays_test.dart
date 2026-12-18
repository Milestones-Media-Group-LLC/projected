import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_cupertino/projected_cupertino.dart';

void main() {
  testWidgets(
    'showCupertinoProjectedDialog and showCupertinoProjectedSheet open and dismiss',
    (tester) async {
      await tester.pumpWidget(
        CupertinoApp(
          home: CupertinoPageScaffold(
            child: Builder(
              builder: (context) => Column(
                children: [
                  CupertinoProjectedButton.filled(
                    onPressed: () {
                      showCupertinoProjectedDialog<void>(
                        context: context,
                        builder: (dialogContext) => CupertinoProjectedDialog(
                          title: const Text('Cupertino Alert'),
                          content: const Text('Alert body'),
                          actions: [
                            CupertinoProjectedButton.tinted(
                              onPressed: () =>
                                  Navigator.of(dialogContext).pop(),
                              child: const Text('Dismiss Alert'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: const Text('Show Alert'),
                  ),
                  CupertinoProjectedButton.tinted(
                    onPressed: () {
                      showCupertinoProjectedSheet<void>(
                        context: context,
                        side: ProjectedSheetSide.right,
                        builder: (sheetContext) => CupertinoProjectedSheet(
                          title: const Text('Inspector Sheet'),
                          side: ProjectedSheetSide.right,
                          footer: CupertinoProjectedButton.filled(
                            onPressed: () => Navigator.of(sheetContext).pop(),
                            child: const Text('Dismiss Sheet'),
                          ),
                          child: const Text('Sheet content'),
                        ),
                      );
                    },
                    child: const Text('Show Sheet'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Show Alert'));
      await tester.pumpAndSettle();
      expect(find.text('Cupertino Alert'), findsOneWidget);

      await tester.tap(find.text('Dismiss Alert'));
      await tester.pumpAndSettle();
      expect(find.text('Cupertino Alert'), findsNothing);

      await tester.tap(find.text('Show Sheet'));
      await tester.pumpAndSettle();
      expect(find.text('Inspector Sheet'), findsOneWidget);

      await tester.tap(find.text('Dismiss Sheet'));
      await tester.pumpAndSettle();
      expect(find.text('Inspector Sheet'), findsNothing);
    },
  );
}
