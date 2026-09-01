import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected_m3/projected_m3.dart';

void main() {
  testWidgets('M3Slider handles interaction correctly', (WidgetTester tester) async {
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
    await tester.dragFrom(
      sliderRect.center,
      const Offset(-50, 0),
    );

    await tester.pumpAndSettle();

    // The value should be updated
    expect(sliderValue < 0.5, isTrue);
  });
}
