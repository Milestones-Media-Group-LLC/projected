import 'dart:ui' show SemanticsAction;

import 'package:flutter/material.dart';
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

  testWidgets('M3Slider exposes slider semantics with 10% steps', (
    WidgetTester tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final changes = <double>[];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: M3Slider(value: 50, min: 0, max: 200, onChanged: changes.add),
        ),
      ),
    );

    final node = tester.getSemantics(find.byType(M3Slider));
    expect(node.value, '25%');
    expect(node.increasedValue, '35%');
    expect(node.decreasedValue, '15%');

    final owner = tester.binding.pipelineOwner.semanticsOwner!;
    owner.performAction(node.id, SemanticsAction.increase);
    owner.performAction(node.id, SemanticsAction.decrease);
    expect(changes, [70, 30]);

    semantics.dispose();
  });
}
