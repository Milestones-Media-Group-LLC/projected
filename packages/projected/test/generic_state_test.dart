import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

enum CustomState implements ProjectedStateInterface {
  normal,
  active,
  error;

  @override
  bool get isInteractive => this != CustomState.error;

  @override
  String get stateName => name;
}

class CustomIntent implements ProjectedIntentInterface {
  @override
  final DateTime timestamp = DateTime.now();

  @override
  String get intentType => 'intent.custom';
}

void main() {
  testWidgets(
    'InteractiveBoundary resolves custom ProjectedStateInterface without casting to InteractionPhase',
    (WidgetTester tester) async {
      CustomState? lastState;
      ProjectedIntentInterface? lastIntent;

      SurfaceProjection projectCustom(int tokens, CustomState state) {
        lastState = state;
        return SurfaceProjection(
          decoration: BoxDecoration(
            color: switch (state) {
              CustomState.normal => const Color(0xFF0055FF),
              CustomState.active => const Color(0xFF00AAFF),
              CustomState.error => const Color(0xFFBA1A1A),
            },
          ),
          contentColor: const Color(0xFFFFFFFF),
          textStyle: const TextStyle(color: Color(0xFFFFFFFF)),
          padding: EdgeInsets.zero,
        );
      }

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: InteractiveBoundary<CustomState, ProjectedIntentInterface>(
            stateResolver: (Set<WidgetState> states) {
              if (states.contains(WidgetState.disabled)) {
                return CustomState.error;
              }
              if (states.contains(WidgetState.pressed)) {
                return CustomState.active;
              }
              return CustomState.normal;
            },
            onIntent: (ProjectedIntentInterface intent) {
              lastIntent = intent;
            },
            builder:
                (
                  BuildContext context,
                  CustomState state,
                  IntentDispatcher<ProjectedIntentInterface>? dispatch,
                ) {
                  return ProjectedSurface(
                    projection: projectCustom(42, state),
                    child: const Text('Custom'),
                  );
                },
          ),
        ),
      );

      expect(lastState, CustomState.normal);

      final TestGesture gesture = await tester.createGesture(pointer: 1);
      await gesture.down(tester.getCenter(find.text('Custom')));
      await tester.pump();
      expect(lastState, CustomState.active);

      await gesture.up();
      await tester.pump();

      expect(lastIntent, isA<TapIntent>());
    },
  );

  testWidgets('InteractiveBoundary supports explicitState with custom state', (
    WidgetTester tester,
  ) async {
    CustomState? lastState;

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: InteractiveBoundary<CustomState, CustomIntent>(
          explicitState: CustomState.error,
          stateResolver: (_) => CustomState.normal,
          builder:
              (
                BuildContext context,
                CustomState state,
                IntentDispatcher<CustomIntent>? dispatch,
              ) {
                lastState = state;
                return const Text('Error State');
              },
        ),
      ),
    );

    expect(lastState, CustomState.error);
  });
}
