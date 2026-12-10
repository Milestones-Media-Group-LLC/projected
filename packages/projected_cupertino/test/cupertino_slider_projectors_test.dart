import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_cupertino/projected_cupertino.dart';

void main() {
  const tokens = CupertinoTokens(
    primary: Color(0xFF007AFF),
    onPrimary: Color(0xFFFFFFFF),
    background: Color(0xFFFFFFFF),
    onBackground: Color(0xFF000000),
  );

  group('CupertinoProjectedSlider Projectors', () {
    test('projectCupertinoSliderActiveTrack handles states', () {
      final idle = projectCupertinoSliderActiveTrack(
        tokens,
        InteractionPhase.idle,
      );
      expect((idle.decoration as BoxDecoration).color, tokens.primary);

      final disabled = projectCupertinoSliderActiveTrack(
        tokens,
        InteractionPhase.disabled,
      );
      expect(
        (disabled.decoration as BoxDecoration).color,
        tokens.primary.withAlpha((255 * 0.38).round()),
      );
    });

    test('projectCupertinoSliderInactiveTrack handles states', () {
      final idle = projectCupertinoSliderInactiveTrack(
        tokens,
        InteractionPhase.idle,
      );
      expect(
        (idle.decoration as BoxDecoration).color,
        tokens.onBackground.withAlpha((255 * 0.20).round()),
      );
    });

    test('projectCupertinoSliderThumb handles states', () {
      final idle = projectCupertinoSliderThumb(tokens, InteractionPhase.idle);
      expect((idle.decoration as BoxDecoration).color, const Color(0xFFFFFFFF));
      expect(idle.scale, 1.0);

      final pressed = projectCupertinoSliderThumb(
        tokens,
        InteractionPhase.pressed,
      );
      expect(pressed.scale, 1.1);

      final disabled = projectCupertinoSliderThumb(
        tokens,
        InteractionPhase.disabled,
      );
      expect(
        (disabled.decoration as BoxDecoration).color,
        const Color(0xFFFFFFFF).withAlpha((255 * 0.6).round()),
      );
      expect((disabled.decoration as BoxDecoration).boxShadow, isNull);
    });
  });
}
