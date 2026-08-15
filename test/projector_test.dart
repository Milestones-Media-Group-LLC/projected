import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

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

  group('M3 Filled Button Projector Tests', () {
    test('Idle phase projection', () {
      final projection = projectM3Filled(colorScheme, InteractionPhase.idle);

      expect(projection.decoration, isA<BoxDecoration>());
      final decoration = projection.decoration as BoxDecoration;
      expect(decoration.color, colorScheme.primary);
      expect(decoration.boxShadow, isEmpty);
      expect(projection.contentColor, colorScheme.onPrimary);
    });

    test('Hovered phase projection', () {
      final projection = projectM3Filled(colorScheme, InteractionPhase.hovered);

      final decoration = projection.decoration as BoxDecoration;
      expect(decoration.color, isNot(colorScheme.primary)); // Blended color
      expect(decoration.boxShadow, isNotEmpty);
      expect(projection.contentColor, colorScheme.onPrimary);
    });

    test('Focused phase projection', () {
      final projection = projectM3Filled(colorScheme, InteractionPhase.focused);

      final decoration = projection.decoration as BoxDecoration;
      expect(decoration.boxShadow, isEmpty);
      expect(projection.contentColor, colorScheme.onPrimary);
    });

    test('Pressed phase projection', () {
      final projection = projectM3Filled(colorScheme, InteractionPhase.pressed);

      final decoration = projection.decoration as BoxDecoration;
      expect(decoration.boxShadow, isEmpty);
      expect(projection.contentColor, colorScheme.onPrimary);
    });

    test('Disabled phase projection', () {
      final projection =
          projectM3Filled(colorScheme, InteractionPhase.disabled);

      final decoration = projection.decoration as BoxDecoration;
      expect(decoration.color,
          colorScheme.onSurface.withAlpha((255 * 0.12).round()));
      expect(decoration.boxShadow, isEmpty);
      expect(projection.contentColor,
          colorScheme.onSurface.withAlpha((255 * 0.38).round()));
    });
  });

  group('M3 Tonal Button Projector Tests', () {
    test('Idle phase projection', () {
      final projection = projectM3Tonal(colorScheme, InteractionPhase.idle);

      expect(projection.decoration, isA<BoxDecoration>());
      final decoration = projection.decoration as BoxDecoration;
      expect(decoration.color, colorScheme.secondaryContainer);
      expect(decoration.boxShadow, isEmpty);
      expect(projection.contentColor, colorScheme.onSecondaryContainer);
    });

    // We can add similar hovered/focused/pressed/disabled tests here.
    // Testing the blending logic directly may be complex, but we can verify it doesn't throw and structure is correct.
  });

  group('M3 Outlined Button Projector Tests', () {
    test('Idle phase projection', () {
      final projection = projectM3Outlined(colorScheme, InteractionPhase.idle);

      expect(projection.decoration, isA<BoxDecoration>());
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
      expect((decoration.border as Border).top.color,
          colorScheme.onSurface.withAlpha((255 * 0.12).round()));
      expect(projection.contentColor,
          colorScheme.onSurface.withAlpha((255 * 0.38).round()));
    });
  });
}
