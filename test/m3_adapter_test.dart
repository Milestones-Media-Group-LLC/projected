import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/src/adapters/material/m3_adapter.dart';
import 'package:projected/src/core/state/standard_interaction_phase.dart';
import 'package:projected/src/m3/m3_button_projectors.dart';
import 'package:projected/src/components/projected_button.dart';
import 'package:projected/src/m3/m3_color_scheme.dart';
import 'package:projected/src/core/intents/standard_intents.dart';

void main() {
  test('M3ProjectionMatrix O(1) caching', () {
    final scheme = const ColorScheme.light().toM3Tokens();
    final matrix = M3ProjectionMatrix.compute(scheme, projectM3Filled);

    // Test cache lookup works for all phases
    for (final phase in InteractionPhase.values) {
      final projection = matrix.project(scheme, phase);
      final raw = projectM3Filled(scheme, phase);
      expect(projection, equals(raw));
    }
  });

  group('M3Button Tests', () {
    Widget buildTestableWidget(Widget child) {
      return MaterialApp(
        home: Scaffold(
          body: child,
        ),
      );
    }

    testWidgets('M3Button.filled renders ProjectedButton correctly', (WidgetTester tester) async {
      bool pressed = false;
      await tester.pumpWidget(
        buildTestableWidget(
          M3Button.filled(
            onPressed: () {
              pressed = true;
            },
            child: const Text('Filled Button'),
          ),
        ),
      );

      final buttonFinder = find.byType(ProjectedButton<M3ColorScheme, InteractionPhase, StandardIntent>);
      expect(buttonFinder, findsOneWidget);
      expect(find.text('Filled Button'), findsOneWidget);

      await tester.tap(buttonFinder);
      await tester.pumpAndSettle();
      expect(pressed, isTrue);
    });

    testWidgets('M3Button.tonal renders ProjectedButton correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          M3Button.tonal(
            onPressed: () {},
            child: const Text('Tonal Button'),
          ),
        ),
      );

      final buttonFinder = find.byType(ProjectedButton<M3ColorScheme, InteractionPhase, StandardIntent>);
      expect(buttonFinder, findsOneWidget);
      expect(find.text('Tonal Button'), findsOneWidget);
    });

    testWidgets('M3Button.outlined renders ProjectedButton correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          M3Button.outlined(
            onPressed: () {},
            child: const Text('Outlined Button'),
          ),
        ),
      );

      final buttonFinder = find.byType(ProjectedButton<M3ColorScheme, InteractionPhase, StandardIntent>);
      expect(buttonFinder, findsOneWidget);
      expect(find.text('Outlined Button'), findsOneWidget);
    });

    testWidgets('M3Button passes disabled state correctly when onPressed is null', (WidgetTester tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          M3Button.filled(
            onPressed: null,
            child: const Text('Disabled Button'),
          ),
        ),
      );

      final button = tester.widget<ProjectedButton<M3ColorScheme, InteractionPhase, StandardIntent>>(
        find.byType(ProjectedButton<M3ColorScheme, InteractionPhase, StandardIntent>),
      );

      expect(button.explicitState, InteractionPhase.disabled);
    });

    testWidgets('M3Button respects explicitState override', (WidgetTester tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          M3Button.filled(
            onPressed: () {},
            explicitState: InteractionPhase.hovered,
            child: const Text('Hovered Button'),
          ),
        ),
      );

      final button = tester.widget<ProjectedButton<M3ColorScheme, InteractionPhase, StandardIntent>>(
        find.byType(ProjectedButton<M3ColorScheme, InteractionPhase, StandardIntent>),
      );

      expect(button.explicitState, InteractionPhase.hovered);
    });

    testWidgets('M3Button cachedProjector returns cached projections', (WidgetTester tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          M3Button.filled(
            onPressed: () {},
            child: const Text('Filled Button'),
          ),
        ),
      );

      // Get the default tokens from the context (via MaterialApp's default theme)
      final BuildContext context = tester.element(find.byType(M3Button));
      final defaultTokens = Theme.of(context).colorScheme.toM3Tokens();

      final button = tester.widget<ProjectedButton<M3ColorScheme, InteractionPhase, StandardIntent>>(
        find.byType(ProjectedButton<M3ColorScheme, InteractionPhase, StandardIntent>),
      );

      // Verify that the cachedProjector accurately projects the defaultTokens
      for (final phase in InteractionPhase.values) {
        final projection = button.projector(defaultTokens, phase);
        final expected = projectM3Filled(defaultTokens, phase);
        expect(projection, equals(expected));
      }

      // Create a dummy token with different colors
      final dummyTokens = const ColorScheme.dark(
        primary: Colors.red,
        onPrimary: Colors.white,
      ).toM3Tokens();

      // Verify that it is actually caching by checking that it returns the values
      // based on the context's tokens, not the tokens passed in (as M3ProjectionMatrix ignores them)
      for (final phase in InteractionPhase.values) {
        final projection = button.projector(dummyTokens, phase);
        final expected = projectM3Filled(defaultTokens, phase);
        expect(projection, equals(expected));
      }
    });
  });
}
