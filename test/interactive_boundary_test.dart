import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

void main() {
  Widget buildTestableBoundary({
    required Widget Function(BuildContext, InteractionPhase) builder,
    VoidCallback? onPressed,
    bool disabled = false,
  }) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: InteractiveBoundary(
        builder: builder,
        onPressed: onPressed,
        disabled: disabled,
      ),
    );
  }

  testWidgets('InteractiveBoundary starts in idle phase', (WidgetTester tester) async {
    InteractionPhase? currentPhase;

    await tester.pumpWidget(buildTestableBoundary(
      onPressed: () {},
      builder: (context, phase) {
        currentPhase = phase;
        return const SizedBox(width: 100, height: 100);
      },
    ));

    expect(currentPhase, InteractionPhase.idle);
  });

  testWidgets('InteractiveBoundary is disabled when disabled flag is true', (WidgetTester tester) async {
    InteractionPhase? currentPhase;

    await tester.pumpWidget(buildTestableBoundary(
      onPressed: () {},
      disabled: true,
      builder: (context, phase) {
        currentPhase = phase;
        return const SizedBox(width: 100, height: 100);
      },
    ));

    expect(currentPhase, InteractionPhase.disabled);
  });

  testWidgets('InteractiveBoundary transitions to pressed on tap down', (WidgetTester tester) async {
    InteractionPhase? currentPhase;

    await tester.pumpWidget(buildTestableBoundary(
      onPressed: () {},
      builder: (context, phase) {
        currentPhase = phase;
        return const SizedBox(width: 100, height: 100);
      },
    ));

    expect(currentPhase, InteractionPhase.idle);

    final gesture = await tester.createGesture(pointer: 1);
    await gesture.down(tester.getCenter(find.byType(SizedBox)));
    await tester.pump();

    expect(currentPhase, InteractionPhase.pressed);

    await gesture.up();
    await tester.pump();

    expect(currentPhase, InteractionPhase.idle);
  });
}
