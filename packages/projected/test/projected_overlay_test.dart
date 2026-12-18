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

  testWidgets(
    'ProjectedDialog applies width constraints, title style, and spaced actions',
    (tester) async {
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: ProjectedDialog(
              projection: SurfaceProjection(
                decoration: BoxDecoration(color: Color(0xFFFFFFFF)),
                padding: EdgeInsets.all(20),
              ),
              title: Text('Dialog Title'),
              titleStyle: TextStyle(fontSize: 22),
              titleTextAlign: TextAlign.center,
              content: Text('Body content'),
              actions: [Text('Cancel'), Text('Confirm')],
              minWidth: 260,
              maxWidth: 340,
              actionSpacing: 10,
            ),
          ),
        ),
      );

      expect(find.text('Dialog Title'), findsOneWidget);
      expect(find.text('Body content'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text('Confirm'), findsOneWidget);

      final size = tester.getSize(find.byType(ProjectedDialog));
      expect(size.width, inInclusiveRange(260, 340));
    },
  );

  testWidgets(
    'ProjectedSheet clamps side sheet width to 0.85 of viewport width',
    (tester) async {
      // Narrow viewport: 300 * 0.85 = 255 < requested 360.
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(size: Size(300, 600)),
            child: Align(
              alignment: Alignment.centerRight,
              child: ProjectedSheet(
                projection: SurfaceProjection(
                  decoration: BoxDecoration(color: Color(0xFFFFFFFF)),
                ),
                side: ProjectedSheetSide.right,
                width: 360,
                title: Text('Side Title'),
                scrollable: true,
                footer: Text('Footer'),
                child: Text('Scrollable Body'),
              ),
            ),
          ),
        ),
      );

      expect(tester.getSize(find.byType(ProjectedSheet)).width, 255);
      expect(find.byType(SingleChildScrollView), findsOneWidget);
      expect(find.text('Side Title'), findsOneWidget);
      expect(find.text('Footer'), findsOneWidget);

      // Wide viewport: 1000 * 0.85 = 850 > requested 360.
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(size: Size(1000, 600)),
            child: Align(
              alignment: Alignment.centerRight,
              child: ProjectedSheet(
                projection: SurfaceProjection(
                  decoration: BoxDecoration(color: Color(0xFFFFFFFF)),
                ),
                side: ProjectedSheetSide.left,
                width: 360,
                child: Text('Wide Side Body'),
              ),
            ),
          ),
        ),
      );

      expect(tester.getSize(find.byType(ProjectedSheet)).width, 360);
    },
  );

  testWidgets(
    'ProjectedSheet enforces bottom sheet maxWidth and renders dragHandle',
    (tester) async {
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(size: Size(1000, 600)),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ProjectedSheet(
                projection: SurfaceProjection(
                  decoration: BoxDecoration(color: Color(0xFFFFFFFF)),
                ),
                side: ProjectedSheetSide.bottom,
                maxWidth: 640,
                dragHandle: SizedBox(
                  key: Key('drag-handle'),
                  width: 32,
                  height: 4,
                ),
                title: Text('Bottom Title'),
                child: Text('Bottom Body'),
              ),
            ),
          ),
        ),
      );

      expect(tester.getSize(find.byType(ProjectedSheet)).width, 640);
      expect(find.byKey(const Key('drag-handle')), findsOneWidget);
      expect(find.text('Bottom Title'), findsOneWidget);
      expect(find.text('Bottom Body'), findsOneWidget);
    },
  );
}
