import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';

/// Projects a filled Cupertino button surface for [tokens] and [phase].
SurfaceProjection projectCupertinoButton(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final baseColor = tokens.primary;

  final backgroundColor = switch (phase) {
    InteractionPhase.disabled => tokens.background.withAlpha(
      (255 * 0.12).round(),
    ),
    InteractionPhase.pressed => baseColor.withAlpha((255 * 0.2).round()),
    _ => baseColor,
  };

  final contentColor = switch (phase) {
    InteractionPhase.disabled => tokens.onBackground.withAlpha(
      (255 * 0.38).round(),
    ),
    InteractionPhase.pressed => tokens.onPrimary.withAlpha((255 * 0.2).round()),
    _ => tokens.onPrimary,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(8.0),
    ),
    contentColor: contentColor,
    textStyle: TextStyle(
      color: contentColor,
      fontWeight: FontWeight.w600,
      fontSize: 16,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
  );
}

/// Projects a translucent Cupertino glass surface for [tokens] and [phase].
SurfaceProjection projectCupertinoGlass(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.background.withAlpha(
        (255 * 0.6).round(),
      ), // Glassmorphism base
      borderRadius: BorderRadius.circular(16.0),
    ),
    contentColor: tokens.onBackground,
    textStyle: TextStyle(
      color: tokens.onBackground,
      fontWeight: FontWeight.w400,
      fontSize: 16,
    ),
    padding: const EdgeInsets.all(16),
  );
}
