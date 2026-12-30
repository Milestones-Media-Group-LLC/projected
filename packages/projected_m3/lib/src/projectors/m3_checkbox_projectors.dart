import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/m3_color_scheme.dart';

Color _blend(Color base, Color overlay, double opacity) {
  return Color.alphaBlend(overlay.withAlpha((255 * opacity).round()), base);
}

/// Projects an unselected Material 3 checkbox surface for [colors] and [phase].
SurfaceProjection projectM3CheckboxUnselected(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final baseColor = colors.onSurfaceVariant;

  final (outlineColor, backgroundColor) = switch (phase) {
    InteractionPhase.disabled => (
      colors.onSurface.withAlpha((255 * 0.38).round()),
      const Color(0x00000000),
    ),
    InteractionPhase.hovered => (
      baseColor,
      colors.onSurface.withAlpha((255 * 0.08).round()),
    ),
    InteractionPhase.focused => (
      baseColor,
      colors.onSurface.withAlpha((255 * 0.10).round()),
    ),
    InteractionPhase.pressed => (
      baseColor,
      colors.onSurface.withAlpha((255 * 0.10).round()),
    ),
    InteractionPhase.idle => (baseColor, const Color(0x00000000)),
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor, // State layer
      borderRadius: BorderRadius.circular(2),
      border: Border.all(color: outlineColor, width: 2),
    ),
    padding: EdgeInsets.zero,
  );
}

/// Projects a selected Material 3 checkbox surface for [colors] and [phase].
SurfaceProjection projectM3CheckboxSelected(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final baseColor = colors.primary;
  final contentColor = colors.onPrimary;

  final (backgroundColor, outlineColor) = switch (phase) {
    InteractionPhase.disabled => (
      colors.onSurface.withAlpha((255 * 0.38).round()),
      colors.onSurface.withAlpha((255 * 0.38).round()),
    ),
    InteractionPhase.hovered => (
      _blend(baseColor, colors.onSurface, 0.08),
      _blend(baseColor, colors.onSurface, 0.08),
    ),
    InteractionPhase.focused => (
      _blend(baseColor, colors.onSurface, 0.10),
      _blend(baseColor, colors.onSurface, 0.10),
    ),
    InteractionPhase.pressed => (
      _blend(baseColor, colors.onSurface, 0.10),
      _blend(baseColor, colors.onSurface, 0.10),
    ),
    InteractionPhase.idle => (baseColor, baseColor),
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(2),
      border: Border.all(color: outlineColor, width: 2),
    ),
    contentColor: switch (phase) {
      InteractionPhase.disabled => colors.surface,
      _ => contentColor,
    },
    padding: EdgeInsets.zero,
  );
}
