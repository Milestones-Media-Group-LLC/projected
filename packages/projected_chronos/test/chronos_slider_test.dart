import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected_chronos/projected_chronos.dart';

void main() {
  testWidgets('ChronosSlider handles interaction correctly', (WidgetTester tester) async {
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

    await tester.dragFrom(
      sliderRect.center,
      const Offset(-50, 0),
    );

    await tester.pumpAndSettle();

    expect(sliderValue < 0.5, isTrue);
  });
}
