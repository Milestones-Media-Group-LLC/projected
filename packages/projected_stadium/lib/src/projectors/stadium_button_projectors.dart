import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/stadium_tokens.dart';
import 'stadium_projector_helpers.dart';

SurfaceProjection projectStadiumButtonPrimary(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = switch (phase) {
    InteractionPhase.disabled => stadiumDisabledBg(tokens),
    InteractionPhase.pressed => stadiumBlend(
      tokens.primary,
      tokens.canvas,
      0.22,
    ),
    InteractionPhase.hovered || InteractionPhase.focused => stadiumBlend(
      tokens.primary,
      tokens.foreground,
      0.14,
    ),
    InteractionPhase.idle => tokens.primary,
  };
  final Color fg = phase == InteractionPhase.disabled
      ? stadiumDisabledFg(tokens)
      : tokens.onPrimary;
  final Color border = switch (phase) {
    InteractionPhase.disabled => stadiumDisabledBorder(tokens),
    InteractionPhase.focused => tokens.foreground,
    InteractionPhase.hovered || InteractionPhase.pressed => stadiumBlend(
      tokens.primary,
      tokens.foreground,
      0.35,
    ),
    InteractionPhase.idle => tokens.primary,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(
        color: border,
        width: phase == InteractionPhase.focused
            ? tokens.borderWidth + 0.5
            : tokens.borderWidth,
      ),
    ),
    contentColor: fg,
    textStyle: TextStyle(
      color: fg,
      fontSize: 13.0,
      fontWeight: FontWeight.w800,
      letterSpacing: 0.8,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
    scale: phase == InteractionPhase.pressed ? 0.97 : 1.0,
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumButtonSecondary(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = switch (phase) {
    InteractionPhase.disabled => stadiumDisabledBg(tokens),
    InteractionPhase.pressed => tokens.surfacePressed,
    InteractionPhase.hovered || InteractionPhase.focused => stadiumBlend(
      tokens.surfaceElevated,
      tokens.secondary,
      0.16,
    ),
    InteractionPhase.idle => tokens.surfaceElevated,
  };
  final Color fg = phase == InteractionPhase.disabled
      ? stadiumDisabledFg(tokens)
      : tokens.foreground;
  final Color border = switch (phase) {
    InteractionPhase.disabled => stadiumDisabledBorder(tokens),
    InteractionPhase.focused => tokens.secondary,
    InteractionPhase.hovered || InteractionPhase.pressed => tokens.borderStrong,
    InteractionPhase.idle => tokens.borderSubtle,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: border, width: tokens.borderWidth),
    ),
    contentColor: fg,
    textStyle: TextStyle(
      color: fg,
      fontSize: 13.0,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.6,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
    scale: phase == InteractionPhase.pressed ? 0.97 : 1.0,
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumButtonOutlined(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = switch (phase) {
    InteractionPhase.disabled => const Color(0x00000000),
    InteractionPhase.pressed => tokens.surfacePressed,
    InteractionPhase.hovered ||
    InteractionPhase.focused => tokens.primary.withAlpha(28),
    InteractionPhase.idle => tokens.surface,
  };
  final Color fg = phase == InteractionPhase.disabled
      ? stadiumDisabledFg(tokens)
      : tokens.foreground;
  final Color border = switch (phase) {
    InteractionPhase.disabled => stadiumDisabledBorder(tokens),
    InteractionPhase.focused => tokens.primary,
    InteractionPhase.hovered || InteractionPhase.pressed => tokens.borderStrong,
    InteractionPhase.idle => tokens.borderStrong,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: border, width: tokens.borderWidth),
    ),
    contentColor: fg,
    textStyle: TextStyle(
      color: fg,
      fontSize: 13.0,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.6,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
    scale: phase == InteractionPhase.pressed ? 0.98 : 1.0,
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumButtonGhost(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = switch (phase) {
    InteractionPhase.pressed => tokens.surfacePressed,
    InteractionPhase.hovered ||
    InteractionPhase.focused => tokens.surfaceElevated.withAlpha(210),
    InteractionPhase.idle ||
    InteractionPhase.disabled => const Color(0x00000000),
  };
  final Color fg = phase == InteractionPhase.disabled
      ? stadiumDisabledFg(tokens)
      : tokens.foreground;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: phase == InteractionPhase.focused
          ? Border.all(color: tokens.borderStrong, width: tokens.borderWidth)
          : null,
    ),
    contentColor: fg,
    textStyle: TextStyle(
      color: fg,
      fontSize: 13.0,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.5,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
    scale: phase == InteractionPhase.pressed ? 0.98 : 1.0,
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumButtonDanger(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color dangerFg = StadiumTokens.contrastForegroundFor(tokens.danger);
  final Color bg = switch (phase) {
    InteractionPhase.disabled => stadiumDisabledBg(tokens),
    InteractionPhase.pressed => stadiumBlend(
      tokens.danger,
      tokens.canvas,
      0.20,
    ),
    InteractionPhase.hovered || InteractionPhase.focused => stadiumBlend(
      tokens.danger,
      tokens.foreground,
      0.12,
    ),
    InteractionPhase.idle => tokens.danger,
  };
  final Color fg = phase == InteractionPhase.disabled
      ? stadiumDisabledFg(tokens)
      : dangerFg;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(
        color: phase == InteractionPhase.focused
            ? tokens.foreground
            : (phase == InteractionPhase.disabled
                  ? stadiumDisabledBorder(tokens)
                  : tokens.danger),
        width: tokens.borderWidth,
      ),
    ),
    contentColor: fg,
    textStyle: TextStyle(
      color: fg,
      fontSize: 13.0,
      fontWeight: FontWeight.w800,
      letterSpacing: 0.8,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
    scale: phase == InteractionPhase.pressed ? 0.97 : 1.0,
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumButtonSelected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = phase == InteractionPhase.pressed
      ? stadiumBlend(tokens.secondary, tokens.canvas, 0.16)
      : tokens.secondary;
  final Color fg = phase == InteractionPhase.disabled
      ? stadiumDisabledFg(tokens)
      : tokens.onSecondary;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled
          ? stadiumDisabledBg(tokens)
          : bg,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(
        color: phase == InteractionPhase.focused
            ? tokens.foreground
            : tokens.secondary,
        width: tokens.borderWidth + 0.5,
      ),
    ),
    contentColor: fg,
    textStyle: TextStyle(
      color: fg,
      fontSize: 13.0,
      fontWeight: FontWeight.w800,
      letterSpacing: 0.8,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
    scale: phase == InteractionPhase.pressed ? 0.97 : 1.0,
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumIconButton(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = switch (phase) {
    InteractionPhase.disabled => stadiumDisabledBg(tokens),
    InteractionPhase.pressed => tokens.surfacePressed,
    InteractionPhase.hovered || InteractionPhase.focused => stadiumBlend(
      tokens.surfaceElevated,
      tokens.primary,
      0.2,
    ),
    InteractionPhase.idle => tokens.surfaceElevated,
  };
  final Color fg = phase == InteractionPhase.disabled
      ? stadiumDisabledFg(tokens)
      : tokens.foreground;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(
        color: phase == InteractionPhase.focused
            ? tokens.primary
            : tokens.borderSubtle,
        width: tokens.borderWidth,
      ),
    ),
    contentColor: fg,
    padding: const EdgeInsets.all(10.0),
    scale: phase == InteractionPhase.pressed ? 0.95 : 1.0,
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumIconButtonSelected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.primary,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.secondary, width: tokens.borderWidth),
    ),
    contentColor: tokens.onPrimary,
    padding: const EdgeInsets.all(10.0),
    scale: phase == InteractionPhase.pressed ? 0.95 : 1.0,
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumIconButtonDanger(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.danger.withAlpha(phase == InteractionPhase.idle ? 42 : 76),
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.danger, width: tokens.borderWidth),
    ),
    contentColor: tokens.danger,
    padding: const EdgeInsets.all(10.0),
    scale: phase == InteractionPhase.pressed ? 0.95 : 1.0,
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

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
