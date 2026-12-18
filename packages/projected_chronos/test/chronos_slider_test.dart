import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected_chronos/projected_chronos.dart';

void main() {
  testWidgets('ChronosSlider handles interaction correctly', (
    WidgetTester tester,
  ) async {
    double sliderValue = 0.5;

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: SizedBox(
            width: 200,
            child: ChronosSlider(
              tokens: ChronosTokens.lcars,
              value: sliderValue,
              onChanged: (val) => sliderValue = val,
            ),
          ),
        ),
      ),
    );

    expect(sliderValue, 0.5);

    final sliderRect = tester.getRect(find.byType(ChronosSlider));

    await tester.dragFrom(sliderRect.center, const Offset(-50, 0));

    await tester.pumpAndSettle();

    expect(sliderValue < 0.5, isTrue);
  });

  testWidgets(
    'ChronosSlider exposes slider Semantics and handles increase/decrease actions',
    (WidgetTester tester) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      try {
        double sliderValue = 0.5;

        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Center(
              child: SizedBox(
                width: 200,
                child: StatefulBuilder(
                  builder: (BuildContext context, StateSetter setState) {
                    return ChronosSlider(
                      tokens: ChronosTokens.lcars,
                      value: sliderValue,
                      semanticLabel: 'Thrusters',
                      onChanged: (val) => setState(() => sliderValue = val),
                    );
                  },
                ),
              ),
            ),
          ),
        );

        final node = tester.getSemantics(find.byType(ChronosSlider));
        expect(
          node,
          isSemantics(
            isSlider: true,
            hasEnabledState: true,
            isEnabled: true,
            label: 'Thrusters',
            value: '50%',
            hasIncreaseAction: true,
            hasDecreaseAction: true,
          ),
        );

        final semanticsOwner = tester
            .renderObject(find.byType(ChronosSlider))
            .owner!
            .semanticsOwner!;
        semanticsOwner.performAction(node.id, SemanticsAction.increase);
        await tester.pumpAndSettle();
        expect(sliderValue, closeTo(0.6, 1e-9));

        semanticsOwner.performAction(
          tester.getSemantics(find.byType(ChronosSlider)).id,
          SemanticsAction.decrease,
        );
        await tester.pumpAndSettle();
        expect(sliderValue, closeTo(0.5, 1e-9));

        await tester.pumpWidget(
          const Directionality(
            textDirection: TextDirection.ltr,
            child: Center(
              child: SizedBox(
                width: 200,
                child: ChronosSlider(
                  tokens: ChronosTokens.lcars,
                  value: 0.5,
                  semanticLabel: 'Locked',
                  onChanged: null,
                ),
              ),
            ),
          ),
        );

        expect(
          tester.getSemantics(find.byType(ChronosSlider)),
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
