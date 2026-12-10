import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

void main() {
  Widget buildTestableBoundary({
    required Widget Function(
      BuildContext,
      InteractionPhase,
      IntentDispatcher<StandardIntent>?,
    )
    builder,
    VoidCallback? onPressed,
    bool disabled = false,
  }) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: disabled),
        onIntent: disabled
            ? null
            : (intent) {
                if (intent is TapIntent) {
                  onPressed?.call();
                }
              },
        builder: builder,
      ),
    );
  }

  testWidgets('InteractiveBoundary starts in idle phase', (
    WidgetTester tester,
  ) async {
    ProjectedStateInterface? currentPhase;

    await tester.pumpWidget(
      buildTestableBoundary(
        onPressed: () {},
        builder: (context, phase, dispatch) {
          currentPhase = phase;
          return const SizedBox(width: 100, height: 100);
        },
      ),
    );

    expect(currentPhase, InteractionPhase.idle);
  });

  testWidgets('InteractiveBoundary is disabled when onIntent is null', (
    WidgetTester tester,
  ) async {
    ProjectedStateInterface? currentPhase;

    await tester.pumpWidget(
      buildTestableBoundary(
        onPressed: () {},
        disabled: true,
        builder: (context, phase, dispatch) {
          currentPhase = phase;
          return const SizedBox(width: 100, height: 100);
        },
      ),
    );

    expect(currentPhase, InteractionPhase.disabled);
  });

  testWidgets('InteractiveBoundary transitions to pressed on tap down', (
    WidgetTester tester,
  ) async {
    ProjectedStateInterface? currentPhase;

    await tester.pumpWidget(
      buildTestableBoundary(
        onPressed: () {},
        builder: (context, phase, dispatch) {
          currentPhase = phase;
          return const SizedBox(width: 100, height: 100);
        },
      ),
    );

    expect(currentPhase, InteractionPhase.idle);

    final gesture = await tester.createGesture(pointer: 1);
    await gesture.down(tester.getCenter(find.byType(SizedBox)));
    await tester.pump();

    expect(currentPhase, InteractionPhase.pressed);

    await gesture.up();
    await tester.pump();

    expect(currentPhase, InteractionPhase.idle);
  });

  testWidgets('InteractiveBoundary activates via keyboard ActivateIntent', (
    WidgetTester tester,
  ) async {
    int taps = 0;

    await tester.pumpWidget(
      buildTestableBoundary(
        onPressed: () => taps++,
        builder: (context, phase, dispatch) {
          return const SizedBox(width: 100, height: 100);
        },
      ),
    );

    final detector = tester.widget<FocusableActionDetector>(
      find.byType(FocusableActionDetector),
    );
    expect(detector.mouseCursor, SystemMouseCursors.click);
    expect(detector.actions?.containsKey(ActivateIntent), isTrue);

    final BuildContext childContext = tester.element(find.byType(SizedBox));
    Actions.invoke(childContext, const ActivateIntent());
    expect(taps, 1);
  });
}
