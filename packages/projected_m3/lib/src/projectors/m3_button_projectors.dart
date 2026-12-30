import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/m3_color_scheme.dart';
import '../tokens/m3_elevation.dart';

Color _blend(Color base, Color overlay, double opacity) {
  return Color.alphaBlend(overlay.withAlpha((255 * opacity).round()), base);
}

/// Projects a filled Material 3 button surface for [colors] and [phase].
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
    InteractionPhase.hovered => (_blend(baseColor, contentColor, 0.08), 1.0),
    InteractionPhase.focused => (_blend(baseColor, contentColor, 0.10), 0.0),
    InteractionPhase.pressed => (_blend(baseColor, contentColor, 0.10), 0.0),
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
  );
}

/// Projects a tonal Material 3 button surface for [colors] and [phase].
SurfaceProjection projectM3Tonal(M3ColorScheme colors, InteractionPhase phase) {
  final baseColor = colors.secondaryContainer;
  final contentColor = colors.onSecondaryContainer;

  final (backgroundColor, elevation) = switch (phase) {
    InteractionPhase.disabled => (
      colors.onSurface.withAlpha((255 * 0.12).round()),
      0.0,
    ),
    InteractionPhase.hovered => (_blend(baseColor, contentColor, 0.08), 1.0),
    InteractionPhase.focused => (_blend(baseColor, contentColor, 0.10), 0.0),
    InteractionPhase.pressed => (_blend(baseColor, contentColor, 0.10), 0.0),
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
  );
}

/// Projects an outlined Material 3 button surface for [colors] and [phase].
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
      _blend(baseColor, contentColor, 0.08),
      colors.outline,
    ),
    InteractionPhase.focused => (
      _blend(baseColor, contentColor, 0.10),
      colors.primary,
    ),
    InteractionPhase.pressed => (
      _blend(baseColor, contentColor, 0.10),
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
  );
}

/// Projects an elevated Material 3 button surface for [colors] and [phase].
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
    InteractionPhase.hovered => (_blend(baseColor, contentColor, 0.08), 2.0),
    InteractionPhase.focused => (_blend(baseColor, contentColor, 0.10), 1.0),
    InteractionPhase.pressed => (_blend(baseColor, contentColor, 0.10), 1.0),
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
  );
}

/// Projects a text Material 3 button surface for [colors] and [phase].
SurfaceProjection projectM3Text(M3ColorScheme colors, InteractionPhase phase) {
  const baseColor = Color(0x00000000);
  final contentColor = colors.primary;

  final (backgroundColor, elevation) = switch (phase) {
    InteractionPhase.disabled => (const Color(0x00000000), 0.0),
    InteractionPhase.hovered => (_blend(baseColor, contentColor, 0.08), 0.0),
    InteractionPhase.focused => (_blend(baseColor, contentColor, 0.10), 0.0),
    InteractionPhase.pressed => (_blend(baseColor, contentColor, 0.10), 0.0),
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
  );
}
