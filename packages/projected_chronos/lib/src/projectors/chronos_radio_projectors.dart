import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/chronos_tokens.dart';
import '../shapes/chronos_bracket_border.dart';

/// Projects a selected [ChronosRadio] indicator surface.
SurfaceProjection projectChronosRadioSelected(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  final borderColor = switch (phase) {
    InteractionPhase.disabled => tokens.borderMuted.withAlpha(
      (255 * 0.35).round(),
    ),
    InteractionPhase.hovered => tokens.borderBright,
    _ => tokens.accent,
  };

  final contentColor = switch (phase) {
    InteractionPhase.disabled => tokens.accent.withAlpha((255 * 0.35).round()),
    _ => tokens.accent,
  };

  return SurfaceProjection(
    decoration: ShapeDecoration(
      color: tokens.surfaceVariant.withAlpha((255 * 0.35).round()),
      shape: const ChronosBracketBorder().copyWith(
        side: BorderSide(color: borderColor, width: 1.0),
      ),
    ),
    contentColor: contentColor,
    padding: EdgeInsets.zero,
  );
}

/// Projects an unselected [ChronosRadio] indicator surface.
SurfaceProjection projectChronosRadioUnselected(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  final borderColor = switch (phase) {
    InteractionPhase.disabled => tokens.borderMuted.withAlpha(
      (255 * 0.35).round(),
    ),
    InteractionPhase.hovered => tokens.borderBright,
    _ => tokens.borderMuted,
  };

  return SurfaceProjection(
    decoration: ShapeDecoration(
      color: const Color(0x00000000),
      shape: const ChronosBracketBorder().copyWith(
        side: BorderSide(color: borderColor, width: 1.0),
      ),
    ),
    contentColor: const Color(0x00000000), // Invisible inner fill
    padding: EdgeInsets.zero,
  );
}
