import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';

SurfaceProjection projectCupertinoButton(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final baseColor = tokens.primary;

  final backgroundColor = switch (phase) {
    InteractionPhase.disabled => tokens.onBackground.withAlpha(
      (255 * 0.12).round(),
    ),
    InteractionPhase.hovered => baseColor.withAlpha((255 * 0.90).round()),
    InteractionPhase.pressed => baseColor.withAlpha((255 * 0.78).round()),
    _ => baseColor,
  };

  final contentColor = switch (phase) {
    InteractionPhase.disabled => tokens.onBackground.withAlpha(
      (255 * 0.38).round(),
    ),
    InteractionPhase.pressed => tokens.onPrimary.withAlpha(
      (255 * 0.85).round(),
    ),
    _ => tokens.onPrimary,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(10.0),
    ),
    contentColor: contentColor,
    textStyle: TextStyle(
      color: contentColor,
      fontWeight: FontWeight.w600,
      fontSize: 16,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
    scale: phase == InteractionPhase.pressed ? 0.98 : 1.0,
    duration: phase == InteractionPhase.pressed
        ? const Duration(milliseconds: 90)
        : const Duration(milliseconds: 180),
  );
}

SurfaceProjection projectCupertinoTintedButton(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final backgroundColor = switch (phase) {
    InteractionPhase.disabled => tokens.onBackground.withAlpha(
      (255 * 0.08).round(),
    ),
    InteractionPhase.hovered => tokens.primary.withAlpha((255 * 0.22).round()),
    InteractionPhase.pressed => tokens.primary.withAlpha((255 * 0.30).round()),
    _ => tokens.primary.withAlpha((255 * 0.15).round()),
  };

  final contentColor = switch (phase) {
    InteractionPhase.disabled => tokens.onBackground.withAlpha(
      (255 * 0.38).round(),
    ),
    InteractionPhase.pressed => tokens.primary.withAlpha((255 * 0.80).round()),
    _ => tokens.primary,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(10.0),
    ),
    contentColor: contentColor,
    textStyle: TextStyle(
      color: contentColor,
      fontWeight: FontWeight.w600,
      fontSize: 16,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
    scale: phase == InteractionPhase.pressed ? 0.98 : 1.0,
    duration: phase == InteractionPhase.pressed
        ? const Duration(milliseconds: 90)
        : const Duration(milliseconds: 180),
  );
}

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
