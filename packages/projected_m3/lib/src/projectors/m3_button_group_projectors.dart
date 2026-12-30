import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/m3_color_scheme.dart';

Color _blend(Color base, Color overlay, double alpha) {
  return Color.alphaBlend(overlay.withAlpha((255 * alpha).round()), base);
}

/// Projects a Material 3 segmented button group item for [colors] and [phase].
///
/// Set [selected] to render the active container tone and pass [borderRadius]
/// matching the item's position inside the group.
SurfaceProjection projectM3ButtonGroupItem(
  M3ColorScheme colors,
  InteractionPhase phase, {
  required bool selected,
  required BorderRadius borderRadius,
  bool drawStartBorder = true,
}) {
  final Color baseBg = selected ? colors.secondaryContainer : colors.surface;
  final Color baseFg = selected
      ? colors.onSecondaryContainer
      : colors.onSurface;
  final Color overlay = selected
      ? colors.onSecondaryContainer
      : colors.onSurface;

  final Color bg = switch (phase) {
    InteractionPhase.disabled =>
      selected
          ? colors.onSurface.withAlpha((255 * 0.12).round())
          : const Color(0x00000000),
    InteractionPhase.hovered => _blend(baseBg, overlay, 0.08),
    InteractionPhase.focused => _blend(baseBg, overlay, 0.10),
    InteractionPhase.pressed => _blend(baseBg, overlay, 0.12),
    InteractionPhase.idle => baseBg,
  };

  final Color fg = switch (phase) {
    InteractionPhase.disabled => colors.onSurface.withAlpha(
      (255 * 0.38).round(),
    ),
    _ => baseFg,
  };

  final Color borderColor = switch (phase) {
    InteractionPhase.disabled => colors.onSurface.withAlpha(
      (255 * 0.12).round(),
    ),
    InteractionPhase.focused => colors.primary,
    _ => colors.outline,
  };

  final side = BorderSide(color: borderColor, width: 1.0);

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: borderRadius,
      border: Border(
        top: side,
        bottom: side,
        right: side,
        left: drawStartBorder ? side : BorderSide.none,
      ),
    ),
    contentColor: fg,
    textStyle: TextStyle(
      color: fg,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.1,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    duration: const Duration(milliseconds: 120),
  );
}
