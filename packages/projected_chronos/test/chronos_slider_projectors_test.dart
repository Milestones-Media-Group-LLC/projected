import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_chronos/projected_chronos.dart';

void main() {
  const tokens = ChronosTokens.lcars;

  group('ChronosSlider Projectors', () {
    test('projectChronosSliderActiveTrack handles states', () {
      final idle = projectChronosSliderActiveTrack(
        tokens,
        InteractionPhase.idle,
      );
      expect((idle.decoration as BoxDecoration).color, tokens.accent);

      final disabled = projectChronosSliderActiveTrack(
        tokens,
        InteractionPhase.disabled,
      );
      expect(
        (disabled.decoration as BoxDecoration).color,
        tokens.borderMuted.withAlpha((255 * 0.35).round()),
      );
    });

    test('projectChronosSliderInactiveTrack handles states', () {
      final idle = projectChronosSliderInactiveTrack(
        tokens,
        InteractionPhase.idle,
      );
      expect((idle.decoration as BoxDecoration).color, tokens.borderMuted);
    });

    test('projectChronosSliderThumb handles states', () {
      final idle = projectChronosSliderThumb(tokens, InteractionPhase.idle);
      expect((idle.decoration as BoxDecoration).color, tokens.accent);

      final hovered = projectChronosSliderThumb(
        tokens,
        InteractionPhase.hovered,
      );
      expect((hovered.decoration as BoxDecoration).color, tokens.borderBright);
    });
  });
}
