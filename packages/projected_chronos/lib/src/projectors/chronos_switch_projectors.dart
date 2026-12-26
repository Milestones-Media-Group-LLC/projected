import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/chronos_tokens.dart';
import '../shapes/chronos_bracket_border.dart';

/// Projects the track of an enabled [ChronosSwitch].
SurfaceProjection projectChronosSwitchTrackSelected(
  ChronosTokens tokens,
  InteractionPhase phase,
) => _projectTrack(tokens, phase, true);

/// Projects the track of an off [ChronosSwitch].
SurfaceProjection projectChronosSwitchTrackUnselected(
  ChronosTokens tokens,
  InteractionPhase phase,
) => _projectTrack(tokens, phase, false);

SurfaceProjection _projectTrack(
  ChronosTokens tokens,
  InteractionPhase phase,
  bool selected,
) {
  final borderColor = switch (phase) {
    InteractionPhase.disabled => tokens.borderMuted.withAlpha(
      (255 * 0.35).round(),
    ),
    InteractionPhase.hovered => tokens.borderBright,
    _ => tokens.borderMuted,
  };

  final backgroundColor = selected
      ? (phase == InteractionPhase.disabled
            ? tokens.surface.withAlpha((255 * 0.35).round())
            : tokens.surfaceVariant)
      : (phase == InteractionPhase.disabled
            ? tokens.background.withAlpha((255 * 0.35).round())
            : tokens.background);

  return SurfaceProjection(
    decoration: ShapeDecoration(
      color: backgroundColor,
      shape: const ChronosBracketBorder().copyWith(
        side: BorderSide(color: borderColor, width: 1.0),
      ),
    ),
    contentColor: selected ? tokens.foreground : tokens.foregroundMuted,
    padding: EdgeInsets.zero,
  );
}

/// Projects the thumb of an enabled [ChronosSwitch].
SurfaceProjection projectChronosSwitchThumbSelected(
  ChronosTokens tokens,
  InteractionPhase phase,
) => _projectThumb(tokens, phase, true);

/// Projects the thumb of an off [ChronosSwitch].
SurfaceProjection projectChronosSwitchThumbUnselected(
  ChronosTokens tokens,
  InteractionPhase phase,
) => _projectThumb(tokens, phase, false);

SurfaceProjection _projectThumb(
  ChronosTokens tokens,
  InteractionPhase phase,
  bool selected,
) {
  final color = selected
      ? (phase == InteractionPhase.disabled
            ? tokens.accent.withAlpha((255 * 0.35).round())
            : tokens.accent)
      : (phase == InteractionPhase.disabled
            ? tokens.borderMuted.withAlpha((255 * 0.35).round())
            : tokens.borderMuted);

  return SurfaceProjection(
    decoration: ShapeDecoration(
      color: color,
      // The thumb in Chronos is rectangular to match the LCARS/Cyberpunk aesthetic.
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2.0)),
    ),
    contentColor: tokens.background,
    padding: EdgeInsets.zero,
    scale: phase == InteractionPhase.pressed ? 0.9 : 1.0,
    duration: const Duration(milliseconds: 150),
    curve: Curves.easeOutCubic,
  );
}
