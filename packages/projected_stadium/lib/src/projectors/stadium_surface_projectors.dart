import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/stadium_tokens.dart';
import 'stadium_projector_helpers.dart';

SurfaceProjection projectStadiumSurface(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surface,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.borderSubtle, width: tokens.borderWidth),
    ),
    contentColor: tokens.foreground,
    textStyle: TextStyle(
      color: tokens.foreground,
      fontSize: 13.0,
      fontWeight: FontWeight.w500,
    ),
    padding: const EdgeInsets.all(14.0),
    duration: Duration.zero,
  );
}

SurfaceProjection projectStadiumPanel(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surface,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.borderStrong, width: tokens.borderWidth),
    ),
    contentColor: tokens.foreground,
    textStyle: TextStyle(
      color: tokens.foreground,
      fontSize: 13.0,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.4,
    ),
    padding: const EdgeInsets.all(14.0),
    duration: Duration.zero,
  );
}

SurfaceProjection projectStadiumCard(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surfaceElevated,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.borderSubtle, width: tokens.borderWidth),
    ),
    contentColor: tokens.foreground,
    textStyle: TextStyle(
      color: tokens.foreground,
      fontSize: 13.0,
      fontWeight: FontWeight.w600,
    ),
    padding: const EdgeInsets.all(14.0),
    duration: Duration.zero,
  );
}

SurfaceProjection projectStadiumBadge(
  StadiumTokens tokens,
  ProjectedTone tone,
) {
  final Color baseAccent = switch (tone) {
    ProjectedTone.neutral => tokens.foregroundMuted,
    ProjectedTone.accent => tokens.primary,
    ProjectedTone.info => tokens.info,
    ProjectedTone.success => tokens.success,
    ProjectedTone.warning => tokens.warning,
    ProjectedTone.danger => tokens.danger,
  };
  final bool solid = tone != ProjectedTone.neutral;
  final Color bg = solid ? baseAccent.withAlpha(38) : tokens.surfaceElevated;
  final Color fg = tone == ProjectedTone.neutral
      ? tokens.foregroundMuted
      : (tone == ProjectedTone.accent &&
                tokens.preset == StadiumPreset.sunlightSideline
            ? tokens.primary
            : (tone == ProjectedTone.accent ? tokens.secondary : baseAccent));

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(4.0),
      border: Border.all(
        color: tone == ProjectedTone.neutral
            ? tokens.borderSubtle
            : baseAccent.withAlpha(180),
        width: 1.0,
      ),
    ),
    contentColor: fg,
    textStyle: TextStyle(
      color: fg,
      fontSize: 11.0,
      fontWeight: FontWeight.w800,
      letterSpacing: 0.8,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    ),
    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 3.0),
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}
