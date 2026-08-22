import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/chronos.dart';
import 'package:projected/src/core/state/standard_interaction_phase.dart';
import 'package:projected/src/theme/chronos/chronos_panel_projector.dart';

void main() {
  group('ChronosPanelProjector Tests', () {
    test('projectChronosPanel returns expected projection for all interaction phases', () {
      final tokens = ChronosTokens.lcars;

      for (final phase in InteractionPhase.values) {
        final projection = projectChronosPanel(tokens, phase);

        expect(projection.decoration, isA<ShapeDecoration>());
        final decoration = projection.decoration as ShapeDecoration;
        expect(decoration.color, equals(tokens.surfaceVariant));
        expect(decoration.shape, isA<ChronosBracketBorder>());
        final border = decoration.shape as ChronosBracketBorder;
        expect(border.asymmetric, isTrue);
        expect(border.side.color, equals(tokens.borderMuted));
        expect(border.side.width, equals(1.0));

        expect(projection.contentColor, equals(tokens.foregroundMuted));

        expect(projection.textStyle, isNotNull);
        expect(projection.textStyle!.color, equals(tokens.foregroundMuted));
        expect(projection.textStyle!.fontFamily, equals('monospace'));
        expect(projection.textStyle!.fontSize, equals(12.0));
        expect(projection.textStyle!.letterSpacing, equals(1.0));

        expect(projection.padding, equals(const EdgeInsets.all(16.0)));
      }
    });
  });
}
