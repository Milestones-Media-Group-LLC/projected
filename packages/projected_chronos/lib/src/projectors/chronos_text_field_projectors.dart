import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/chronos_tokens.dart';

/// Projects the container surface for a [ChronosTextField].
SurfaceProjection projectChronosTextField(
  ChronosTokens tokens,
  InteractionPhase state,
) {
  final alpha = switch (state) {
    InteractionPhase.disabled => 0.5,
    _ => 1.0,
  };

  final borderAlpha = switch (state) {
    InteractionPhase.disabled => 0.3,
    InteractionPhase.focused => 1.0,
    InteractionPhase.hovered => 0.8,
    _ => 0.5,
  };

  final borderColor = state == InteractionPhase.focused
      ? tokens.accent
      : tokens.foregroundMuted;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surface.withValues(alpha: alpha * 0.3),
      border: Border(
        bottom: BorderSide(
          color: borderColor.withValues(alpha: borderAlpha),
          width: 2.0,
        ),
      ),
    ),
    textStyle: TextStyle(
      color: tokens.foreground.withValues(alpha: alpha),
      fontFamily: 'Courier',
      fontSize: 14.0,
    ),
    contentColor: tokens.foreground.withValues(alpha: alpha),
    padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
  );
}
