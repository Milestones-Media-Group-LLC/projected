import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected_cupertino/projected_cupertino.dart';

void main() {
  testWidgets('CupertinoProjectedSlider handles interaction correctly', (
    WidgetTester tester,
  ) async {
    double sliderValue = 0.5;

    await tester.pumpWidget(
      CupertinoApp(
        home: CupertinoPageScaffold(
          child: Center(
            child: SizedBox(
              width: 200,
              child: CupertinoProjectedSlider(
                value: sliderValue,
                onChanged: (val) => sliderValue = val,
              ),
            ),
          ),
        ),
      ),
    );

    expect(sliderValue, 0.5);

    final sliderRect = tester.getRect(find.byType(CupertinoProjectedSlider));

    await tester.dragFrom(sliderRect.center, const Offset(50, 0));

    await tester.pumpAndSettle();

    expect(sliderValue > 0.5, isTrue);
  });

  testWidgets(
    'CupertinoProjectedSlider exposes slider Semantics and handles increase/decrease actions',
    (WidgetTester tester) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      try {
        double sliderValue = 0.5;

        await tester.pumpWidget(
          CupertinoApp(
            home: CupertinoPageScaffold(
              child: Center(
                child: SizedBox(
                  width: 200,
                  child: StatefulBuilder(
                    builder: (BuildContext context, StateSetter setState) {
                      return CupertinoProjectedSlider(
                        value: sliderValue,
                        semanticLabel: 'Brightness',
                        onChanged: (val) => setState(() => sliderValue = val),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        );

        final node = tester.getSemantics(find.byType(CupertinoProjectedSlider));
        expect(
          node,
          isSemantics(
            isSlider: true,
            hasEnabledState: true,
            isEnabled: true,
            label: 'Brightness',
            value: '50%',
            hasIncreaseAction: true,
            hasDecreaseAction: true,
          ),
        );

        final semanticsOwner = tester
            .renderObject(find.byType(CupertinoProjectedSlider))
            .owner!
            .semanticsOwner!;
        semanticsOwner.performAction(node.id, SemanticsAction.increase);
        await tester.pumpAndSettle();
        expect(sliderValue, closeTo(0.6, 1e-9));

        semanticsOwner.performAction(
          tester.getSemantics(find.byType(CupertinoProjectedSlider)).id,
          SemanticsAction.decrease,
        );
        await tester.pumpAndSettle();
        expect(sliderValue, closeTo(0.5, 1e-9));

        await tester.pumpWidget(
          const CupertinoApp(
            home: CupertinoPageScaffold(
              child: Center(
                child: SizedBox(
                  width: 200,
                  child: CupertinoProjectedSlider(
                    value: 0.5,
                    semanticLabel: 'Locked',
                    onChanged: null,
                  ),
                ),
              ),
            ),
          ),
        );

        expect(
          tester.getSemantics(find.byType(CupertinoProjectedSlider)),
          isSemantics(
            isSlider: true,
            hasEnabledState: true,
            isEnabled: false,
            hasIncreaseAction: false,
            hasDecreaseAction: false,
          ),
        );
      } finally {
        handle.dispose();
      }
    },
  );
}
