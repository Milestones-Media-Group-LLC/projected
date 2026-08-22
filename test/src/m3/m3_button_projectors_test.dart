import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/src/m3/m3_button_projectors.dart';
import 'package:projected/src/m3/m3_color_scheme.dart';
import 'package:projected/src/core/state/standard_interaction_phase.dart';

void main() {
  const colorScheme = M3ColorScheme(
    primary: Color(0xFF6750A4),
    onPrimary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFE8DEF8),
    onSecondaryContainer: Color(0xFF1D192B),
    outline: Color(0xFF79747E),
    surface: Color(0xFFFFFBFE),
    onSurface: Color(0xFF1C1B1F),
  );

  group('projectM3Filled Tests', () {
    test('Idle phase projection', () {
      final projection = projectM3Filled(colorScheme, InteractionPhase.idle);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, colorScheme.primary);
      expect(decoration.boxShadow, isEmpty);
      expect(projection.contentColor, colorScheme.onPrimary);
    });

    test('Hovered phase projection', () {
      final projection = projectM3Filled(colorScheme, InteractionPhase.hovered);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, isNot(colorScheme.primary));
      expect(decoration.boxShadow, isNotEmpty);
      expect(projection.contentColor, colorScheme.onPrimary);
    });

    test('Focused phase projection', () {
      final projection = projectM3Filled(colorScheme, InteractionPhase.focused);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, isNot(colorScheme.primary));
      expect(decoration.boxShadow, isEmpty);
      expect(projection.contentColor, colorScheme.onPrimary);
    });

    test('Pressed phase projection', () {
      final projection = projectM3Filled(colorScheme, InteractionPhase.pressed);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, isNot(colorScheme.primary));
      expect(decoration.boxShadow, isEmpty);
      expect(projection.contentColor, colorScheme.onPrimary);
    });

    test('Disabled phase projection', () {
      final projection = projectM3Filled(colorScheme, InteractionPhase.disabled);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, colorScheme.onSurface.withAlpha((255 * 0.12).round()));
      expect(decoration.boxShadow, isEmpty);
      expect(projection.contentColor, colorScheme.onSurface.withAlpha((255 * 0.38).round()));
    });
  });

  group('projectM3Tonal Tests', () {
    test('Idle phase projection', () {
      final projection = projectM3Tonal(colorScheme, InteractionPhase.idle);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, colorScheme.secondaryContainer);
      expect(decoration.boxShadow, isEmpty);
      expect(projection.contentColor, colorScheme.onSecondaryContainer);
    });

    test('Hovered phase projection', () {
      final projection = projectM3Tonal(colorScheme, InteractionPhase.hovered);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, isNot(colorScheme.secondaryContainer));
      expect(decoration.boxShadow, isNotEmpty);
      expect(projection.contentColor, colorScheme.onSecondaryContainer);
    });

    test('Focused phase projection', () {
      final projection = projectM3Tonal(colorScheme, InteractionPhase.focused);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, isNot(colorScheme.secondaryContainer));
      expect(decoration.boxShadow, isEmpty);
      expect(projection.contentColor, colorScheme.onSecondaryContainer);
    });

    test('Pressed phase projection', () {
      final projection = projectM3Tonal(colorScheme, InteractionPhase.pressed);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, isNot(colorScheme.secondaryContainer));
      expect(decoration.boxShadow, isEmpty);
      expect(projection.contentColor, colorScheme.onSecondaryContainer);
    });

    test('Disabled phase projection', () {
      final projection = projectM3Tonal(colorScheme, InteractionPhase.disabled);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, colorScheme.onSurface.withAlpha((255 * 0.12).round()));
      expect(decoration.boxShadow, isEmpty);
      expect(projection.contentColor, colorScheme.onSurface.withAlpha((255 * 0.38).round()));
    });
  });

  group('projectM3Outlined Tests', () {
    test('Idle phase projection', () {
      final projection = projectM3Outlined(colorScheme, InteractionPhase.idle);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, const Color(0x00000000));
      expect(decoration.border, isA<Border>());
      expect((decoration.border as Border).top.color, colorScheme.outline);
      expect(decoration.boxShadow, isNull);
      expect(projection.contentColor, colorScheme.primary);
    });

    test('Hovered phase projection', () {
      final projection = projectM3Outlined(colorScheme, InteractionPhase.hovered);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, isNot(const Color(0x00000000)));
      expect(decoration.border, isA<Border>());
      expect((decoration.border as Border).top.color, colorScheme.outline);
      expect(projection.contentColor, colorScheme.primary);
    });

    test('Focused phase projection', () {
      final projection = projectM3Outlined(colorScheme, InteractionPhase.focused);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, isNot(const Color(0x00000000)));
      expect(decoration.border, isA<Border>());
      expect((decoration.border as Border).top.color, colorScheme.primary);
      expect(projection.contentColor, colorScheme.primary);
    });

    test('Pressed phase projection', () {
      final projection = projectM3Outlined(colorScheme, InteractionPhase.pressed);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, isNot(const Color(0x00000000)));
      expect(decoration.border, isA<Border>());
      expect((decoration.border as Border).top.color, colorScheme.outline);
      expect(projection.contentColor, colorScheme.primary);
    });

    test('Disabled phase projection', () {
      final projection = projectM3Outlined(colorScheme, InteractionPhase.disabled);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, const Color(0x00000000));
      expect(decoration.border, isA<Border>());
      expect((decoration.border as Border).top.color, colorScheme.onSurface.withAlpha((255 * 0.12).round()));
      expect(projection.contentColor, colorScheme.onSurface.withAlpha((255 * 0.38).round()));
    });
  });
}
