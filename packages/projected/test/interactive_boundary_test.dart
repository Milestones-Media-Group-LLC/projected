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

  testWidgets(
    'minTapTargetSize grows the hit area without resizing the child',
    (WidgetTester tester) async {
      var taps = 0;
      const childKey = Key('child');

      Widget boundary({required Widget child}) =>
          InteractiveBoundary<InteractionPhase, StandardIntent>(
            minTapTargetSize: const Size.square(48),
            stateResolver: (states) => InteractionPhase.resolve(states),
            onIntent: (intent) => taps++,
            builder: (context, phase, dispatch) => child,
          );

      // A small child keeps its size, centered inside a 48x48 hit area.
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: boundary(
              child: const SizedBox(key: childKey, width: 18, height: 18),
            ),
          ),
        ),
      );

      final center = tester.getCenter(find.byKey(childKey));
      expect(tester.getSize(find.byKey(childKey)), const Size(18, 18));

      await tester.tapAt(center + const Offset(20, 0));
      expect(taps, 1, reason: 'inside the 48px target, outside the 18px child');

      await tester.tapAt(center + const Offset(0, -30));
      expect(taps, 1, reason: 'outside the 48px target');

      // A tight width still stretches the child; only the height grows.
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 200,
              child: boundary(child: const SizedBox(key: childKey, height: 10)),
            ),
          ),
        ),
      );

      expect(tester.getSize(find.byKey(childKey)), const Size(200, 10));
      expect(
        tester.getSize(
          find.byType(InteractiveBoundary<InteractionPhase, StandardIntent>),
        ),
        const Size(200, 48),
      );
    },
  );
}
