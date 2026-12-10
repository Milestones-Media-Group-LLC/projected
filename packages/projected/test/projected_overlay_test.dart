import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

void main() {
  Widget buildHost(Widget child) {
    return WidgetsApp(
      color: const Color(0xFF000000),
      pageRouteBuilder: <T>(RouteSettings settings, WidgetBuilder builder) =>
          PageRouteBuilder<T>(
            settings: settings,
            pageBuilder: (context, _, _) => builder(context),
          ),
      home: child,
    );
  }

  testWidgets('showProjectedModal opens and returns popped result', (
    tester,
  ) async {
    String? result;

    await tester.pumpWidget(
      buildHost(
        Builder(
          builder: (context) => GestureDetector(
            onTap: () async {
              result = await showProjectedModal<String>(
                context: context,
                builder: (dialogContext) => GestureDetector(
                  onTap: () => Navigator.of(dialogContext).pop('confirmed'),
                  child: const Text('Confirm Modal'),
                ),
              );
            },
            child: const Text('Launch Modal'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Launch Modal'));
    await tester.pumpAndSettle();
    expect(find.text('Confirm Modal'), findsOneWidget);

    await tester.tap(find.text('Confirm Modal'));
    await tester.pumpAndSettle();
    expect(find.text('Confirm Modal'), findsNothing);
    expect(result, 'confirmed');
  });

  testWidgets('showProjectedSheet opens side sheet and dismisses', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHost(
        Builder(
          builder: (context) => GestureDetector(
            onTap: () {
              showProjectedSheet<void>(
                context: context,
                side: ProjectedSheetSide.right,
                builder: (sheetContext) => GestureDetector(
                  onTap: () => Navigator.of(sheetContext).pop(),
                  child: const Text('Close Sheet'),
                ),
              );
            },
            child: const Text('Launch Sheet'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Launch Sheet'));
    await tester.pumpAndSettle();
    expect(find.text('Close Sheet'), findsOneWidget);

    await tester.tap(find.text('Close Sheet'));
    await tester.pumpAndSettle();
    expect(find.text('Close Sheet'), findsNothing);
  });
}
