import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected_m3/projected_m3.dart';

void main() {
  testWidgets('M3Slider handles interaction correctly', (
    WidgetTester tester,
  ) async {
    double sliderValue = 0.5;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 200,
              child: M3Slider(
                value: sliderValue,
                onChanged: (val) => sliderValue = val,
              ),
            ),
          ),
        ),
      ),
    );

    // Initial state
    expect(sliderValue, 0.5);

    final sliderRect = tester.getRect(find.byType(M3Slider));

    // Simulate a drag to the left
    await tester.dragFrom(sliderRect.center, const Offset(-50, 0));

    await tester.pumpAndSettle();

    // The value should be updated
    expect(sliderValue < 0.5, isTrue);
  });

  testWidgets(
    'M3Slider exposes slider Semantics and handles increase/decrease actions',
    (WidgetTester tester) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      try {
        double sliderValue = 0.5;

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Center(
                child: SizedBox(
                  width: 200,
                  child: StatefulBuilder(
                    builder: (BuildContext context, StateSetter setState) {
                      return M3Slider(
                        value: sliderValue,
                        semanticLabel: 'Volume',
                        onChanged: (val) => setState(() => sliderValue = val),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        );

        final node = tester.getSemantics(find.byType(M3Slider));
        expect(
          node,
          isSemantics(
            isSlider: true,
            hasEnabledState: true,
            isEnabled: true,
            label: 'Volume',
            value: '50%',
            hasIncreaseAction: true,
            hasDecreaseAction: true,
          ),
        );

        final semanticsOwner = tester
            .renderObject(find.byType(M3Slider))
            .owner!
            .semanticsOwner!;
        semanticsOwner.performAction(node.id, SemanticsAction.increase);
        await tester.pumpAndSettle();
        expect(sliderValue, closeTo(0.6, 1e-9));

        semanticsOwner.performAction(
          tester.getSemantics(find.byType(M3Slider)).id,
          SemanticsAction.decrease,
        );
        await tester.pumpAndSettle();
        expect(sliderValue, closeTo(0.5, 1e-9));

        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: Center(
                child: SizedBox(
                  width: 200,
                  child: M3Slider(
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
          tester.getSemantics(find.byType(M3Slider)),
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
