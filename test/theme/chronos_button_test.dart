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
      expect(decoration.shape, isA<ChronosBracketBorder>());
      expect((decoration.shape as ChronosBracketBorder).side.color, equals(ChronosTokens.lcars.borderMuted));
      expect((decoration.shape as ChronosBracketBorder).side.width, equals(1.0));

      // Test Hovered
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: ProjectedButton.chronos(
            child: const Text('Test'),
            explicitState: InteractionPhase.hovered,
          ),
        ),
      );

      final hoveredSurface = tester.widget<ProjectedSurface>(find.byType(ProjectedSurface));
      final hoveredDecoration = hoveredSurface.projection.decoration as ShapeDecoration;
      expect(hoveredDecoration.color, equals(Color.alphaBlend(
        ChronosTokens.lcars.accent.withValues(alpha: 0.15),
        ChronosTokens.lcars.surface,
      )));
      expect(hoveredSurface.projection.contentColor, equals(ChronosTokens.lcars.foreground));
      expect(hoveredSurface.projection.scale, equals(1.0));
      expect((hoveredDecoration.shape as ChronosBracketBorder).side.color, equals(ChronosTokens.lcars.borderBright));
      expect((hoveredDecoration.shape as ChronosBracketBorder).side.width, equals(1.0));

      // Test Pressed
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
      expect((pressedDecoration.shape as ChronosBracketBorder).side.color, equals(ChronosTokens.lcars.borderBright));
      expect((pressedDecoration.shape as ChronosBracketBorder).side.width, equals(1.0));

      // Test Focused
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: ProjectedButton.chronos(
            child: const Text('Test'),
            explicitState: InteractionPhase.focused,
          ),
        ),
      );

      final focusedSurface = tester.widget<ProjectedSurface>(find.byType(ProjectedSurface));
      final focusedDecoration = focusedSurface.projection.decoration as ShapeDecoration;
      expect(focusedDecoration.color, equals(ChronosTokens.lcars.surface));
      expect(focusedSurface.projection.contentColor, equals(ChronosTokens.lcars.foreground));
      expect(focusedSurface.projection.scale, equals(1.0));
      expect((focusedDecoration.shape as ChronosBracketBorder).side.color, equals(ChronosTokens.lcars.borderBright));
      expect((focusedDecoration.shape as ChronosBracketBorder).side.width, equals(2.0));

      // Test Disabled
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: ProjectedButton.chronos(
            child: const Text('Test'),
            explicitState: InteractionPhase.disabled,
          ),
        ),
      );

      final disabledSurface = tester.widget<ProjectedSurface>(find.byType(ProjectedSurface));
      final disabledDecoration = disabledSurface.projection.decoration as ShapeDecoration;
      expect(disabledDecoration.color, equals(ChronosTokens.lcars.surface.withValues(alpha: 0.35)));
      expect(disabledSurface.projection.contentColor, equals(ChronosTokens.lcars.foregroundMuted.withValues(alpha: 0.35)));
      expect(disabledSurface.projection.scale, equals(1.0));
      expect((disabledDecoration.shape as ChronosBracketBorder).side.color, equals(ChronosTokens.lcars.borderMuted.withValues(alpha: 0.35)));
      expect((disabledDecoration.shape as ChronosBracketBorder).side.width, equals(1.0));
    });
  });
}
