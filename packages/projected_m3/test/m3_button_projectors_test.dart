import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_m3/projected_m3.dart';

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
      final projection = projectM3Filled(
        colorScheme,
        InteractionPhase.disabled,
      );
      final decoration = projection.decoration as BoxDecoration;

      expect(
        decoration.color,
        colorScheme.onSurface.withAlpha((255 * 0.12).round()),
      );
      expect(decoration.boxShadow, isEmpty);
      expect(
        projection.contentColor,
        colorScheme.onSurface.withAlpha((255 * 0.38).round()),
      );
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

      expect(
        decoration.color,
        colorScheme.onSurface.withAlpha((255 * 0.12).round()),
      );
      expect(decoration.boxShadow, isEmpty);
      expect(
        projection.contentColor,
        colorScheme.onSurface.withAlpha((255 * 0.38).round()),
      );
    });
  });

  group('projectM3Outlined Tests', () {
    test('Idle phase projection', () {
      final projection = projectM3Outlined(colorScheme, InteractionPhase.idle);
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, const Color(0x00000000));
      expect(decoration.border, isA<Border>());
      expect((decoration.border! as Border).top.color, colorScheme.outline);
      expect(decoration.boxShadow, isNull);
      expect(projection.contentColor, colorScheme.primary);
    });

    test('Hovered phase projection', () {
      final projection = projectM3Outlined(
        colorScheme,
        InteractionPhase.hovered,
      );
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, isNot(const Color(0x00000000)));
      expect(decoration.border, isA<Border>());
      expect((decoration.border! as Border).top.color, colorScheme.outline);
      expect(projection.contentColor, colorScheme.primary);
    });

    test('Focused phase projection', () {
      final projection = projectM3Outlined(
        colorScheme,
        InteractionPhase.focused,
      );
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, isNot(const Color(0x00000000)));
      expect(decoration.border, isA<Border>());
      expect((decoration.border! as Border).top.color, colorScheme.primary);
      expect(projection.contentColor, colorScheme.primary);
    });

    test('Pressed phase projection', () {
      final projection = projectM3Outlined(
        colorScheme,
        InteractionPhase.pressed,
      );
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, isNot(const Color(0x00000000)));
      expect(decoration.border, isA<Border>());
      expect((decoration.border! as Border).top.color, colorScheme.outline);
      expect(projection.contentColor, colorScheme.primary);
    });

    test('Disabled phase projection', () {
      final projection = projectM3Outlined(
        colorScheme,
        InteractionPhase.disabled,
      );
      final decoration = projection.decoration as BoxDecoration;

      expect(decoration.color, const Color(0x00000000));
      expect(decoration.border, isA<Border>());
      expect(
        (decoration.border! as Border).top.color,
        colorScheme.onSurface.withAlpha((255 * 0.12).round()),
      );
      expect(
        projection.contentColor,
        colorScheme.onSurface.withAlpha((255 * 0.38).round()),
      );
    });
  });

  group('projectM3Elevated Tests', () {
    test('Idle, hovered, and disabled projections', () {
      final idle = projectM3Elevated(colorScheme, InteractionPhase.idle);
      final idleDec = idle.decoration as BoxDecoration;
      expect(idleDec.color, colorScheme.surface);
      expect(idleDec.boxShadow, isNotEmpty);
      expect(idle.contentColor, colorScheme.primary);

      final hovered = projectM3Elevated(colorScheme, InteractionPhase.hovered);
      final hoveredDec = hovered.decoration as BoxDecoration;
      expect(hoveredDec.color, isNot(colorScheme.surface));
      expect(hoveredDec.boxShadow, isNotEmpty);

      final disabled = projectM3Elevated(
        colorScheme,
        InteractionPhase.disabled,
      );
      final disabledDec = disabled.decoration as BoxDecoration;
      expect(
        disabledDec.color,
        colorScheme.onSurface.withAlpha((255 * 0.12).round()),
      );
      expect(disabledDec.boxShadow, isEmpty);
      expect(
        disabled.contentColor,
        colorScheme.onSurface.withAlpha((255 * 0.38).round()),
      );
    });
  });

  group('projectM3Text Tests', () {
    test('Idle, hovered, and disabled projections', () {
      final idle = projectM3Text(colorScheme, InteractionPhase.idle);
      final idleDec = idle.decoration as BoxDecoration;
      expect(idleDec.color, const Color(0x00000000));
      expect(idleDec.boxShadow, isEmpty);
      expect(idle.contentColor, colorScheme.primary);

      final hovered = projectM3Text(colorScheme, InteractionPhase.hovered);
      final hoveredDec = hovered.decoration as BoxDecoration;
      expect(hoveredDec.color, isNot(const Color(0x00000000)));

      final disabled = projectM3Text(colorScheme, InteractionPhase.disabled);
      final disabledDec = disabled.decoration as BoxDecoration;
      expect(disabledDec.color, const Color(0x00000000));
      expect(
        disabled.contentColor,
        colorScheme.onSurface.withAlpha((255 * 0.38).round()),
      );
    });
  });
}
