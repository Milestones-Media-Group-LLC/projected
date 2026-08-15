import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/chronos.dart';
import 'package:projected/src/core/state/standard_interaction_phase.dart';
import 'package:projected/src/components/projected_button.dart';
import 'package:projected/src/core/primitives/projected_surface.dart';

void main() {
  group('ChronosButtonProjector Tests', () {
    testWidgets('projectChronosButton projects valid states', (WidgetTester tester) async {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: ProjectedButton.chronos(
            child: const Text('Test'),
            explicitState: InteractionPhase.idle,
          ),
        ),
      );

      final surface = tester.widget<ProjectedSurface>(find.byType(ProjectedSurface));
      expect(surface.projection.decoration, isA<ShapeDecoration>());
      final decoration = surface.projection.decoration as ShapeDecoration;
      expect(decoration.color, equals(ChronosTokens.lcars.surface));
      expect(surface.projection.contentColor, equals(ChronosTokens.lcars.foreground));
      expect(surface.projection.scale, equals(1.0));

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: ProjectedButton.chronos(
            child: const Text('Test'),
            explicitState: InteractionPhase.pressed,
          ),
        ),
      );

      final pressedSurface = tester.widget<ProjectedSurface>(find.byType(ProjectedSurface));
      final pressedDecoration = pressedSurface.projection.decoration as ShapeDecoration;
      expect(pressedDecoration.color, equals(ChronosTokens.lcars.accent));
      expect(pressedSurface.projection.contentColor, equals(ChronosTokens.lcars.background));
      expect(pressedSurface.projection.scale, equals(0.97));
    });
  });
}
