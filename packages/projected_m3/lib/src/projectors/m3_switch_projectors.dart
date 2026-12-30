import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/m3_color_scheme.dart';

Color _blend(Color base, Color overlay, double opacity) {
  return Color.alphaBlend(overlay.withAlpha((255 * opacity).round()), base);
}

/// Projects an unselected Material 3 switch track for [colors] and [phase].
SurfaceProjection projectM3SwitchTrackUnselected(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final (backgroundColor, outlineColor) = switch (phase) {
    InteractionPhase.disabled => (
      colors.surfaceContainerHighest.withAlpha((255 * 0.12).round()),
      colors.onSurface.withAlpha((255 * 0.12).round()),
    ),
    InteractionPhase.hovered => (
      _blend(colors.surfaceContainerHighest, colors.onSurface, 0.08),
      colors.outline,
    ),
    InteractionPhase.focused => (
      _blend(colors.surfaceContainerHighest, colors.onSurface, 0.10),
      colors.outline,
    ),
    InteractionPhase.pressed => (
      _blend(colors.surfaceContainerHighest, colors.onSurface, 0.10),
      colors.outline,
    ),
    InteractionPhase.idle => (colors.surfaceContainerHighest, colors.outline),
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(16), // Height is 32, so radius 16
      border: Border.all(color: outlineColor, width: 2),
    ),
    padding: EdgeInsets.zero,
  );
}

/// Projects a selected Material 3 switch track for [colors] and [phase].
SurfaceProjection projectM3SwitchTrackSelected(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final baseColor = colors.primary;
  final contentColor = colors.onPrimary;

  final backgroundColor = switch (phase) {
    InteractionPhase.disabled => colors.onSurface.withAlpha(
      (255 * 0.12).round(),
    ),
    InteractionPhase.hovered => _blend(baseColor, contentColor, 0.08),
    InteractionPhase.focused => _blend(baseColor, contentColor, 0.10),
    InteractionPhase.pressed => _blend(baseColor, contentColor, 0.10),
    InteractionPhase.idle => baseColor,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: backgroundColor, width: 2), // Solid border
    ),
    padding: EdgeInsets.zero,
  );
}

/// Projects an unselected Material 3 switch thumb for [colors] and [phase].
SurfaceProjection projectM3SwitchThumbUnselected(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final baseColor = colors.outline;
  final contentColor = colors.onSurface;

  final backgroundColor = switch (phase) {
    InteractionPhase.disabled => colors.onSurface.withAlpha(
      (255 * 0.38).round(),
    ),
    InteractionPhase.hovered => _blend(
      colors.onSurfaceVariant,
      contentColor,
      0.08,
    ), // Slightly darker
    InteractionPhase.focused => _blend(
      colors.onSurfaceVariant,
      contentColor,
      0.10,
    ),
    InteractionPhase.pressed => _blend(
      colors.onSurfaceVariant,
      contentColor,
      0.10,
    ),
    InteractionPhase.idle => baseColor,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
    padding: EdgeInsets.zero,
  );
}

/// Projects a selected Material 3 switch thumb for [colors] and [phase].
SurfaceProjection projectM3SwitchThumbSelected(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final baseColor = colors.onPrimary;
  final contentColor = colors.primary;

  final backgroundColor = switch (phase) {
    InteractionPhase.disabled => colors.surface.withAlpha((255 * 1.0).round()),
    InteractionPhase.hovered => _blend(
      colors.primaryContainer,
      contentColor,
      0.08,
    ),
    InteractionPhase.focused => _blend(
      colors.primaryContainer,
      contentColor,
      0.10,
    ),
    InteractionPhase.pressed => _blend(
      colors.primaryContainer,
      contentColor,
      0.10,
    ),
    InteractionPhase.idle => baseColor,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
    padding: EdgeInsets.zero,
  );
}
