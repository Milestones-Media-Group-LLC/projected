import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/m3_color_scheme.dart';

Color _blend(Color base, Color overlay, double opacity) {
  return Color.alphaBlend(overlay.withAlpha((255 * opacity).round()), base);
}

/// Projects a filled Material 3 text field surface for [colors] and [phase].
SurfaceProjection projectM3FilledTextField(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final baseColor = colors.surface;
  final contentColor = colors.onSurface;

  final backgroundColor = switch (phase) {
    InteractionPhase.disabled => colors.onSurface.withAlpha(
      (255 * 0.04).round(),
    ),
    InteractionPhase.hovered => _blend(baseColor, contentColor, 0.08),
    InteractionPhase.focused => _blend(baseColor, contentColor, 0.12),
    InteractionPhase.pressed => _blend(baseColor, contentColor, 0.12),
    InteractionPhase.idle => _blend(baseColor, contentColor, 0.04),
  };

  final indicatorColor = switch (phase) {
    InteractionPhase.disabled => colors.onSurface.withAlpha(
      (255 * 0.38).round(),
    ),
    InteractionPhase.hovered => colors.onSurface,
    InteractionPhase.focused => colors.primary,
    _ => colors.onSurface.withAlpha((255 * 0.7).round()),
  };

  final indicatorThickness = phase == InteractionPhase.focused ? 2.0 : 1.0;

  final finalContentColor = phase == InteractionPhase.disabled
      ? colors.onSurface.withAlpha((255 * 0.38).round())
      : contentColor;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(4),
        topRight: Radius.circular(4),
      ),
      border: Border(
        bottom: BorderSide(color: indicatorColor, width: indicatorThickness),
      ),
    ),
    contentColor: finalContentColor,
    textStyle: TextStyle(
      color: finalContentColor,
      fontWeight: FontWeight.w400,
      fontSize: 16,
    ),
    padding: const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 16,
    ), // Padding adjusted for standard input
  );
}

/// Projects an outlined Material 3 text field surface for [colors] and [phase].
SurfaceProjection projectM3OutlinedTextField(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  const backgroundColor = Color(0x00000000); // Transparent
  final contentColor = colors.onSurface;

  final outlineColor = switch (phase) {
    InteractionPhase.disabled => colors.onSurface.withAlpha(
      (255 * 0.12).round(),
    ),
    InteractionPhase.hovered => colors.onSurface,
    InteractionPhase.focused => colors.primary,
    _ => colors.outline,
  };

  final outlineThickness = phase == InteractionPhase.focused ? 2.0 : 1.0;

  final finalContentColor = phase == InteractionPhase.disabled
      ? colors.onSurface.withAlpha((255 * 0.38).round())
      : contentColor;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(4),
      border: Border.all(color: outlineColor, width: outlineThickness),
    ),
    contentColor: finalContentColor,
    textStyle: TextStyle(
      color: finalContentColor,
      fontWeight: FontWeight.w400,
      fontSize: 16,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
  );
}
