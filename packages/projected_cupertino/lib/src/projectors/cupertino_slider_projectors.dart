import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';

/// Projects the active track of a Cupertino slider for [tokens] and [phase].
SurfaceProjection projectCupertinoSliderActiveTrack(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final baseColor = tokens.primary;

  final color = switch (phase) {
    InteractionPhase.disabled => tokens.primary.withAlpha((255 * 0.38).round()),
    _ => baseColor,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(2),
    ),
    contentColor: tokens.onPrimary,
    padding: EdgeInsets.zero,
    textStyle: const TextStyle(),
  );
}

/// Projects the inactive track of a Cupertino slider for [tokens] and [phase].
SurfaceProjection projectCupertinoSliderInactiveTrack(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final baseColor = tokens.background.withAlpha((255 * 0.12).round());

  final color = switch (phase) {
    InteractionPhase.disabled => tokens.background.withAlpha(
      (255 * 0.08).round(),
    ),
    _ => baseColor,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(2),
    ),
    contentColor: tokens.onBackground,
    padding: EdgeInsets.zero,
    textStyle: const TextStyle(),
  );
}

/// Projects the thumb of a Cupertino slider for [tokens] and [phase].
SurfaceProjection projectCupertinoSliderThumb(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final baseColor = tokens.background;

  final color = switch (phase) {
    InteractionPhase.disabled => tokens.background.withAlpha(
      (255 * 0.5).round(),
    ),
    InteractionPhase.pressed => tokens.background.withAlpha(
      (255 * 0.8).round(),
    ),
    _ => baseColor,
  };

  final scale = phase == InteractionPhase.pressed ? 1.1 : 1.0;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: color,
      shape: BoxShape.circle,
      boxShadow: phase != InteractionPhase.disabled
          ? const [
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 3.0,
                offset: Offset(0, 1.5),
              ),
            ]
          : null,
    ),
    scale: scale,
    contentColor: tokens.primary,
    padding: EdgeInsets.zero,
    textStyle: const TextStyle(),
  );
}
