import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected_cupertino/projected_cupertino.dart';

void main() {
  testWidgets('CupertinoProjectedSlider handles interaction correctly', (WidgetTester tester) async {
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

    await tester.dragFrom(
      sliderRect.center,
      const Offset(50, 0),
    );

    await tester.pumpAndSettle();

    expect(sliderValue > 0.5, isTrue);
  });
}
