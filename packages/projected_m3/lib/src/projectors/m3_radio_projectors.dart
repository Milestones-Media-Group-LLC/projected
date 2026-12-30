import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/m3_color_scheme.dart';

Color _blend(Color base, Color overlay, double opacity) {
  return Color.alphaBlend(overlay.withAlpha((255 * opacity).round()), base);
}

/// Projects an unselected Material 3 radio surface for [colors] and [phase].
SurfaceProjection projectM3RadioUnselected(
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
      colors.onSurface,
      colors.onSurface.withAlpha((255 * 0.08).round()),
    ),
    InteractionPhase.focused => (
      colors.onSurface,
      colors.onSurface.withAlpha((255 * 0.10).round()),
    ),
    InteractionPhase.pressed => (
      colors.onSurface,
      colors.onSurface.withAlpha((255 * 0.10).round()),
    ),
    InteractionPhase.idle => (baseColor, const Color(0x00000000)),
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor, // State layer
      shape: BoxShape.circle,
      border: Border.all(color: outlineColor, width: 2),
    ),
    padding: EdgeInsets.zero,
  );
}

/// Projects a selected Material 3 radio surface for [colors] and [phase].
SurfaceProjection projectM3RadioSelected(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final baseColor = colors.primary;

  final (outlineColor, backgroundColor) = switch (phase) {
    InteractionPhase.disabled => (
      colors.onSurface.withAlpha((255 * 0.38).round()),
      const Color(0x00000000),
    ),
    InteractionPhase.hovered => (
      _blend(baseColor, colors.onSurface, 0.08),
      colors.primary.withAlpha((255 * 0.08).round()),
    ),
    InteractionPhase.focused => (
      _blend(baseColor, colors.onSurface, 0.10),
      colors.primary.withAlpha((255 * 0.10).round()),
    ),
    InteractionPhase.pressed => (
      _blend(baseColor, colors.onSurface, 0.10),
      colors.primary.withAlpha((255 * 0.10).round()),
    ),
    InteractionPhase.idle => (baseColor, const Color(0x00000000)),
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      shape: BoxShape.circle,
      border: Border.all(color: outlineColor, width: 2),
    ),
    contentColor: switch (phase) {
      InteractionPhase.disabled => colors.onSurface.withAlpha(
        (255 * 0.38).round(),
      ),
      _ => baseColor,
    },
    padding: EdgeInsets.zero,
  );
}
