import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';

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

SurfaceProjection projectCupertinoSliderInactiveTrack(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final color = switch (phase) {
    InteractionPhase.disabled => tokens.onBackground.withAlpha(
      (255 * 0.10).round(),
    ),
    _ => tokens.onBackground.withAlpha((255 * 0.20).round()),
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

SurfaceProjection projectCupertinoSliderThumb(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  const baseColor = Color(0xFFFFFFFF);

  final color = switch (phase) {
    InteractionPhase.disabled => baseColor.withAlpha((255 * 0.6).round()),
    InteractionPhase.pressed => baseColor.withAlpha((255 * 0.9).round()),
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
