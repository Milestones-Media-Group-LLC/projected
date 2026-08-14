import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

enum CustomState implements ProjectedStateInterface {
  normal,
  loading,
  error;

  @override
  bool get isInteractive => this == CustomState.normal;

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
  testWidgets('ProjectedButton can use custom state and intents',
      (tester) async {
    CustomState? lastState;
    ProjectedIntentInterface? lastIntent;

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: ProjectedButton<int, CustomState, ProjectedIntentInterface>(
          tokens: 42,
          projector: (tokens, state) {
            lastState = state;
            return const SurfaceProjection(
              decoration: BoxDecoration(),
              contentColor: Color(0xFF000000),
              textStyle: TextStyle(),
              padding: EdgeInsets.zero,
            );
          },
          explicitState: CustomState.normal,
          onIntent: (intent) {
            lastIntent = intent;
          },
          child: const Text('Custom'),
        ),
      ),
    );

    expect(lastState, CustomState.normal);

    final gesture = await tester.createGesture(pointer: 1);
    await gesture.down(tester.getCenter(find
        .byType(ProjectedButton<int, CustomState, ProjectedIntentInterface>)));
    await tester.pump();
    await gesture.up();
    await tester.pump();

    expect(lastIntent, isA<TapIntent>());
  });
}
