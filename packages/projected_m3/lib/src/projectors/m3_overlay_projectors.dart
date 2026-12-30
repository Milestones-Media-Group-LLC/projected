import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/m3_color_scheme.dart';
import '../tokens/m3_elevation.dart';

/// Projects a Material 3 dialog surface for [colors] and [phase].
SurfaceProjection projectM3Dialog(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: colors.surface,
      borderRadius: BorderRadius.circular(28),
      border: Border.all(
        color: colors.outline.withAlpha((255 * 0.2).round()),
        width: 1,
      ),
      boxShadow: toBoxShadows(3.0, colors.onSurface),
    ),
    contentColor: colors.onSurface,
    textStyle: TextStyle(color: colors.onSurface, fontSize: 14, height: 1.4),
    padding: const EdgeInsets.all(24),
  );
}

/// Projects a Material 3 side sheet surface anchored to [side] for [colors]
/// and [phase].
SurfaceProjection projectM3SideSheet(
  M3ColorScheme colors,
  InteractionPhase phase, {
  ProjectedSheetSide side = ProjectedSheetSide.right,
}) {
  final radius = side == ProjectedSheetSide.left
      ? const BorderRadius.horizontal(right: Radius.circular(16))
      : const BorderRadius.horizontal(left: Radius.circular(16));

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: colors.surface,
      borderRadius: radius,
      border: Border.all(
        color: colors.outline.withAlpha((255 * 0.25).round()),
        width: 1,
      ),
      boxShadow: toBoxShadows(2.0, colors.onSurface),
    ),
    contentColor: colors.onSurface,
    textStyle: TextStyle(color: colors.onSurface, fontSize: 14, height: 1.4),
    padding: const EdgeInsets.all(24),
  );
}

/// Projects a Material 3 bottom sheet surface for [colors] and [phase].
SurfaceProjection projectM3BottomSheet(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: colors.surface,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      border: Border.all(
        color: colors.outline.withAlpha((255 * 0.2).round()),
        width: 1,
      ),
      boxShadow: toBoxShadows(3.0, colors.onSurface),
    ),
    contentColor: colors.onSurface,
    textStyle: TextStyle(color: colors.onSurface, fontSize: 14, height: 1.4),
    padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
  );
}
