import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/chronos_tokens.dart';

/// Projects a checked [ChronosCheckbox] surface for [state].
SurfaceProjection projectChronosCheckboxSelected(
  ChronosTokens tokens,
  InteractionPhase state,
) {
  final alpha = switch (state) {
    InteractionPhase.disabled => 0.3,
    InteractionPhase.hovered => 0.8,
    InteractionPhase.pressed => 0.6,
    _ => 1.0,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.accent.withValues(alpha: alpha * 0.2),
      border: Border.all(
        color: tokens.accent.withValues(alpha: alpha),
        width: 1.5,
      ),
      borderRadius: BorderRadius.circular(2.0), // LCARS is very boxy
    ),
    contentColor: tokens.accent.withValues(alpha: alpha),
    textStyle: const TextStyle(),
    padding: EdgeInsets.zero,
  );
}

/// Projects an unchecked [ChronosCheckbox] surface for [state].
SurfaceProjection projectChronosCheckboxUnselected(
  ChronosTokens tokens,
  InteractionPhase state,
) {
  final alpha = switch (state) {
    InteractionPhase.disabled => 0.2,
    InteractionPhase.hovered => 0.6,
    InteractionPhase.pressed => 0.4,
    _ => 0.4,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: const Color(0x00000000),
      border: Border.all(
        color: tokens.foregroundMuted.withValues(alpha: alpha),
        width: 1.5,
      ),
      borderRadius: BorderRadius.circular(2.0),
    ),
    contentColor: const Color(0x00000000),
    textStyle: const TextStyle(),
    padding: EdgeInsets.zero,
  );
}
