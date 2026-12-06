import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_m3/projected_m3.dart';

void main() {
  const colors = M3ColorScheme(
    primary: Color(0xFF6750A4),
    onPrimary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFE8DEF8),
    onSecondaryContainer: Color(0xFF1D192B),
    surface: Color(0xFFFFFBFE),
    onSurface: Color(0xFF1C1B1F),
    outline: Color(0xFF79747E),
    surfaceContainerHighest: Color(0xFFE7E0EC),
    onSurfaceVariant: Color(0xFF49454F),
    primaryContainer: Color(0xFFEADDFF),
    onPrimaryContainer: Color(0xFF21005D),
  );

  group('M3Slider Projectors', () {
    test('projectM3SliderActiveTrack handles states', () {
      final idle = projectM3SliderActiveTrack(colors, InteractionPhase.idle);
      expect((idle.decoration as BoxDecoration).color, colors.primary);

      final disabled = projectM3SliderActiveTrack(
        colors,
        InteractionPhase.disabled,
      );
      expect(
        (disabled.decoration as BoxDecoration).color,
        colors.onSurface.withAlpha((255 * 0.38).round()),
      );
    });

    test('projectM3SliderInactiveTrack handles states', () {
      final idle = projectM3SliderInactiveTrack(colors, InteractionPhase.idle);
      expect(
        (idle.decoration as BoxDecoration).color,
        colors.surfaceContainerHighest,
      );

      final disabled = projectM3SliderInactiveTrack(
        colors,
        InteractionPhase.disabled,
      );
      expect(
        (disabled.decoration as BoxDecoration).color,
        colors.onSurface.withAlpha((255 * 0.12).round()),
      );
    });

    test('projectM3SliderThumb handles states', () {
      final idle = projectM3SliderThumb(colors, InteractionPhase.idle);
      expect((idle.decoration as BoxDecoration).color, colors.primary);
      expect(idle.scale, 1.0);

      final pressed = projectM3SliderThumb(colors, InteractionPhase.pressed);
      expect(pressed.scale, 1.2);

      final disabled = projectM3SliderThumb(colors, InteractionPhase.disabled);
      expect(
        (disabled.decoration as BoxDecoration).color,
        colors.onSurface.withAlpha((255 * 0.38).round()),
      );
      expect((disabled.decoration as BoxDecoration).boxShadow, isNull);
    });
  });
}
