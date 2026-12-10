import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/m3_color_scheme.dart';
import '../tokens/m3_elevation.dart';

Color _blend(Color base, Color overlay, double opacity) {
  return Color.alphaBlend(overlay.withAlpha((255 * opacity).round()), base);
}

SurfaceProjection projectM3Filled(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final baseColor = colors.primary;
  final contentColor = colors.onPrimary;

  final (backgroundColor, elevation) = switch (phase) {
    InteractionPhase.disabled => (
      colors.onSurface.withAlpha((255 * 0.12).round()),
      0.0,
    ),
    InteractionPhase.hovered => (_blend(baseColor, contentColor, 0.10), 1.0),
    InteractionPhase.focused => (_blend(baseColor, contentColor, 0.12), 0.0),
    InteractionPhase.pressed => (_blend(baseColor, contentColor, 0.18), 0.0),
    InteractionPhase.idle => (baseColor, 0.0),
  };

  final finalContentColor = phase == InteractionPhase.disabled
      ? colors.onSurface.withAlpha((255 * 0.38).round())
      : contentColor;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(20), // Standard M3 fully rounded
      boxShadow: toBoxShadows(elevation, colors.onSurface),
    ),
    contentColor: finalContentColor,
    textStyle: TextStyle(
      color: finalContentColor,
      fontWeight: FontWeight.w500,
      fontSize: 14,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
    scale: phase == InteractionPhase.pressed ? 0.96 : 1.0,
    duration: phase == InteractionPhase.pressed
        ? const Duration(milliseconds: 70)
        : const Duration(milliseconds: 150),
  );
}

SurfaceProjection projectM3Tonal(M3ColorScheme colors, InteractionPhase phase) {
  final baseColor = colors.secondaryContainer;
  final contentColor = colors.onSecondaryContainer;

  final (backgroundColor, elevation) = switch (phase) {
    InteractionPhase.disabled => (
      colors.onSurface.withAlpha((255 * 0.12).round()),
      0.0,
    ),
    InteractionPhase.hovered => (_blend(baseColor, contentColor, 0.10), 1.0),
    InteractionPhase.focused => (_blend(baseColor, contentColor, 0.12), 0.0),
    InteractionPhase.pressed => (_blend(baseColor, contentColor, 0.18), 0.0),
    InteractionPhase.idle => (baseColor, 0.0),
  };

  final finalContentColor = phase == InteractionPhase.disabled
      ? colors.onSurface.withAlpha((255 * 0.38).round())
      : contentColor;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(20),
      boxShadow: toBoxShadows(elevation, colors.onSurface),
    ),
    contentColor: finalContentColor,
    textStyle: TextStyle(
      color: finalContentColor,
      fontWeight: FontWeight.w500,
      fontSize: 14,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
    scale: phase == InteractionPhase.pressed ? 0.96 : 1.0,
    duration: phase == InteractionPhase.pressed
        ? const Duration(milliseconds: 70)
        : const Duration(milliseconds: 150),
  );
}

SurfaceProjection projectM3Outlined(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  const baseColor = Color(0x00000000);
  final contentColor = colors.primary;

  final (backgroundColor, outlineColor) = switch (phase) {
    InteractionPhase.disabled => (
      const Color(0x00000000),
      colors.onSurface.withAlpha((255 * 0.12).round()),
    ),
    InteractionPhase.hovered => (
      _blend(baseColor, contentColor, 0.10),
      colors.outline,
    ),
    InteractionPhase.focused => (
      _blend(baseColor, contentColor, 0.12),
      colors.primary,
    ),
    InteractionPhase.pressed => (
      _blend(baseColor, contentColor, 0.18),
      colors.outline,
    ),
    InteractionPhase.idle => (baseColor, colors.outline),
  };

  final finalContentColor = phase == InteractionPhase.disabled
      ? colors.onSurface.withAlpha((255 * 0.38).round())
      : contentColor;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: outlineColor),
    ),
    contentColor: finalContentColor,
    textStyle: TextStyle(
      color: finalContentColor,
      fontWeight: FontWeight.w500,
      fontSize: 14,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
    scale: phase == InteractionPhase.pressed ? 0.96 : 1.0,
    duration: phase == InteractionPhase.pressed
        ? const Duration(milliseconds: 70)
        : const Duration(milliseconds: 150),
  );
}

SurfaceProjection projectM3Elevated(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final baseColor = colors.surface;
  final contentColor = colors.primary;

  final (backgroundColor, elevation) = switch (phase) {
    InteractionPhase.disabled => (
      colors.onSurface.withAlpha((255 * 0.12).round()),
      0.0,
    ),
    InteractionPhase.hovered => (_blend(baseColor, contentColor, 0.10), 2.0),
    InteractionPhase.focused => (_blend(baseColor, contentColor, 0.12), 1.0),
    InteractionPhase.pressed => (_blend(baseColor, contentColor, 0.18), 1.0),
    InteractionPhase.idle => (baseColor, 1.0),
  };

  final finalContentColor = phase == InteractionPhase.disabled
      ? colors.onSurface.withAlpha((255 * 0.38).round())
      : contentColor;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(20),
      boxShadow: toBoxShadows(elevation, colors.onSurface),
    ),
    contentColor: finalContentColor,
    textStyle: TextStyle(
      color: finalContentColor,
      fontWeight: FontWeight.w500,
      fontSize: 14,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
    scale: phase == InteractionPhase.pressed ? 0.96 : 1.0,
    duration: phase == InteractionPhase.pressed
        ? const Duration(milliseconds: 70)
        : const Duration(milliseconds: 150),
  );
}

SurfaceProjection projectM3Text(M3ColorScheme colors, InteractionPhase phase) {
  const baseColor = Color(0x00000000);
  final contentColor = colors.primary;

  final (backgroundColor, elevation) = switch (phase) {
    InteractionPhase.disabled => (const Color(0x00000000), 0.0),
    InteractionPhase.hovered => (_blend(baseColor, contentColor, 0.10), 0.0),
    InteractionPhase.focused => (_blend(baseColor, contentColor, 0.12), 0.0),
    InteractionPhase.pressed => (_blend(baseColor, contentColor, 0.18), 0.0),
    InteractionPhase.idle => (baseColor, 0.0),
  };

  final finalContentColor = phase == InteractionPhase.disabled
      ? colors.onSurface.withAlpha((255 * 0.38).round())
      : contentColor;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(20),
      boxShadow: toBoxShadows(elevation, colors.onSurface),
    ),
    contentColor: finalContentColor,
    textStyle: TextStyle(
      color: finalContentColor,
      fontWeight: FontWeight.w500,
      fontSize: 14,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
    scale: phase == InteractionPhase.pressed ? 0.96 : 1.0,
    duration: phase == InteractionPhase.pressed
        ? const Duration(milliseconds: 70)
        : const Duration(milliseconds: 150),
  );
}
