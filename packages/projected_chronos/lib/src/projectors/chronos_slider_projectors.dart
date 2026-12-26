import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/chronos_tokens.dart';

/// Projects the filled active track of a [ChronosSlider].
SurfaceProjection projectChronosSliderActiveTrack(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  final baseColor = tokens.accent;

  final color = switch (phase) {
    InteractionPhase.disabled => tokens.borderMuted.withAlpha(
      (255 * 0.35).round(),
    ),
    _ => baseColor,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(color: color),
    contentColor: tokens.foreground,
    padding: EdgeInsets.zero,
    textStyle: const TextStyle(),
  );
}

/// Projects the unfilled inactive track of a [ChronosSlider].
SurfaceProjection projectChronosSliderInactiveTrack(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  final baseColor = tokens.borderMuted;

  final color = switch (phase) {
    InteractionPhase.disabled => tokens.borderMuted.withAlpha(
      (255 * 0.15).round(),
    ),
    _ => baseColor,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(color: color),
    contentColor: tokens.foregroundMuted,
    padding: EdgeInsets.zero,
    textStyle: const TextStyle(),
  );
}

/// Projects the draggable thumb of a [ChronosSlider].
SurfaceProjection projectChronosSliderThumb(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  final baseColor = tokens.accent;

  final color = switch (phase) {
    InteractionPhase.disabled => tokens.borderMuted.withAlpha(
      (255 * 0.5).round(),
    ),
    InteractionPhase.hovered => tokens.borderBright,
    InteractionPhase.pressed => tokens.accent,
    _ => baseColor,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(4),
    ),
    contentColor: tokens.foreground,
    padding: EdgeInsets.zero,
    textStyle: const TextStyle(),
  );
}
