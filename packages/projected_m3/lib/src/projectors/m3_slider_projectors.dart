import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/m3_color_scheme.dart';

Color _blend(Color base, Color overlay, double alpha) {
  return Color.alphaBlend(overlay.withAlpha((255 * alpha).round()), base);
}

/// Projects the active track of a Material 3 slider for [colors] and [phase].
SurfaceProjection projectM3SliderActiveTrack(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final baseColor = colors.primary;

  final color = switch (phase) {
    InteractionPhase.disabled => colors.onSurface.withAlpha(
      (255 * 0.38).round(),
    ),
    _ => baseColor,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(2),
    ),
    contentColor: colors.onPrimary,
    padding: EdgeInsets.zero,
    textStyle: const TextStyle(),
  );
}

/// Projects the inactive track of a Material 3 slider for [colors] and [phase].
SurfaceProjection projectM3SliderInactiveTrack(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final baseColor = colors.surfaceContainerHighest;

  final color = switch (phase) {
    InteractionPhase.disabled => colors.onSurface.withAlpha(
      (255 * 0.12).round(),
    ),
    _ => baseColor,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(2),
    ),
    contentColor: colors.onSurfaceVariant,
    padding: EdgeInsets.zero,
    textStyle: const TextStyle(),
  );
}

/// Projects the thumb of a Material 3 slider for [colors] and [phase].
SurfaceProjection projectM3SliderThumb(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final baseColor = colors.primary;

  final color = switch (phase) {
    InteractionPhase.disabled => colors.onSurface.withAlpha(
      (255 * 0.38).round(),
    ),
    InteractionPhase.hovered => _blend(baseColor, colors.primary, 0.08),
    InteractionPhase.focused => _blend(baseColor, colors.primary, 0.10),
    InteractionPhase.pressed => _blend(baseColor, colors.primary, 0.10),
    InteractionPhase.idle => baseColor,
  };

  final scale = phase == InteractionPhase.pressed ? 1.2 : 1.0;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: color,
      shape: BoxShape.circle,
      boxShadow: phase != InteractionPhase.disabled
          ? const [
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 2.0,
                offset: Offset(0, 1),
              ),
            ]
          : null,
    ),
    scale: scale,
    contentColor: colors.onPrimary,
    padding: EdgeInsets.zero,
    textStyle: const TextStyle(),
  );
}
