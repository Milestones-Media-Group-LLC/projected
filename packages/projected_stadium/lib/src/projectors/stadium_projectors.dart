import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../pack/stadium_slots.dart';
import '../tokens/stadium_tokens.dart';

const Duration _kStadiumDuration = Duration(milliseconds: 110);
const Curve _kStadiumCurve = Curves.easeOutCubic;

Color _blend(Color base, Color overlay, double t) =>
    Color.lerp(base, overlay, t)!;

Color _disabledBg(StadiumTokens tokens) =>
    tokens.surfaceElevated.withAlpha(115);

Color _disabledFg(StadiumTokens tokens) =>
    tokens.foregroundMuted.withAlpha(110);

Color _disabledBorder(StadiumTokens tokens) =>
    tokens.borderSubtle.withAlpha(115);

SurfaceProjection projectStadiumButtonPrimary(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = switch (phase) {
    InteractionPhase.disabled => _disabledBg(tokens),
    InteractionPhase.pressed => _blend(tokens.primary, tokens.canvas, 0.22),
    InteractionPhase.hovered ||
    InteractionPhase.focused => _blend(tokens.primary, tokens.foreground, 0.14),
    InteractionPhase.idle => tokens.primary,
  };
  final Color fg = phase == InteractionPhase.disabled
      ? _disabledFg(tokens)
      : tokens.onPrimary;
  final Color border = switch (phase) {
    InteractionPhase.disabled => _disabledBorder(tokens),
    InteractionPhase.focused => tokens.foreground,
    InteractionPhase.hovered ||
    InteractionPhase.pressed => _blend(tokens.primary, tokens.foreground, 0.35),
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
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumButtonSecondary(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = switch (phase) {
    InteractionPhase.disabled => _disabledBg(tokens),
    InteractionPhase.pressed => tokens.surfacePressed,
    InteractionPhase.hovered || InteractionPhase.focused => _blend(
      tokens.surfaceElevated,
      tokens.secondary,
      0.16,
    ),
    InteractionPhase.idle => tokens.surfaceElevated,
  };
  final Color fg = phase == InteractionPhase.disabled
      ? _disabledFg(tokens)
      : tokens.foreground;
  final Color border = switch (phase) {
    InteractionPhase.disabled => _disabledBorder(tokens),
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
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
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
      ? _disabledFg(tokens)
      : tokens.foreground;
  final Color border = switch (phase) {
    InteractionPhase.disabled => _disabledBorder(tokens),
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
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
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
      ? _disabledFg(tokens)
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
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumButtonDanger(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color dangerFg = StadiumTokens.contrastForegroundFor(tokens.danger);
  final Color bg = switch (phase) {
    InteractionPhase.disabled => _disabledBg(tokens),
    InteractionPhase.pressed => _blend(tokens.danger, tokens.canvas, 0.20),
    InteractionPhase.hovered ||
    InteractionPhase.focused => _blend(tokens.danger, tokens.foreground, 0.12),
    InteractionPhase.idle => tokens.danger,
  };
  final Color fg = phase == InteractionPhase.disabled
      ? _disabledFg(tokens)
      : dangerFg;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(
        color: phase == InteractionPhase.focused
            ? tokens.foreground
            : (phase == InteractionPhase.disabled
                  ? _disabledBorder(tokens)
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
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumButtonSelected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = phase == InteractionPhase.pressed
      ? _blend(tokens.secondary, tokens.canvas, 0.16)
      : tokens.secondary;
  final Color fg = phase == InteractionPhase.disabled
      ? _disabledFg(tokens)
      : tokens.onSecondary;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled ? _disabledBg(tokens) : bg,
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
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumIconButton(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = switch (phase) {
    InteractionPhase.disabled => _disabledBg(tokens),
    InteractionPhase.pressed => tokens.surfacePressed,
    InteractionPhase.hovered || InteractionPhase.focused => _blend(
      tokens.surfaceElevated,
      tokens.primary,
      0.2,
    ),
    InteractionPhase.idle => tokens.surfaceElevated,
  };
  final Color fg = phase == InteractionPhase.disabled
      ? _disabledFg(tokens)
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
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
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
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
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
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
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
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumSwitchTrackSelected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = phase == InteractionPhase.disabled
      ? _disabledBg(tokens)
      : tokens.primary;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(
        color: phase == InteractionPhase.focused
            ? tokens.foreground
            : tokens.secondary,
        width: tokens.borderWidth,
      ),
    ),
    contentColor: tokens.onPrimary,
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumSwitchTrackUnselected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = phase == InteractionPhase.disabled
      ? _disabledBg(tokens)
      : (phase == InteractionPhase.pressed
            ? tokens.surfacePressed
            : tokens.surfaceElevated);
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(
        color:
            phase == InteractionPhase.focused ||
                phase == InteractionPhase.hovered
            ? tokens.borderStrong
            : tokens.borderSubtle,
        width: tokens.borderWidth,
      ),
    ),
    contentColor: tokens.foregroundMuted,
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumSwitchThumbSelected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled
          ? _disabledFg(tokens)
          : tokens.onPrimary,
      borderRadius: BorderRadius.circular(4.0),
    ),
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumSwitchThumbUnselected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled
          ? _disabledFg(tokens)
          : tokens.foregroundMuted,
      borderRadius: BorderRadius.circular(4.0),
    ),
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumCheckboxSelected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled
          ? _disabledBg(tokens)
          : tokens.primary,
      borderRadius: BorderRadius.circular(4.0),
      border: Border.all(
        color: phase == InteractionPhase.focused
            ? tokens.foreground
            : tokens.primary,
        width: tokens.borderWidth,
      ),
    ),
    contentColor: phase == InteractionPhase.disabled
        ? _disabledFg(tokens)
        : tokens.onPrimary,
    scale: phase == InteractionPhase.pressed ? 0.94 : 1.0,
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumCheckboxUnselected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.pressed
          ? tokens.surfacePressed
          : tokens.surfaceElevated,
      borderRadius: BorderRadius.circular(4.0),
      border: Border.all(
        color: phase == InteractionPhase.disabled
            ? _disabledBorder(tokens)
            : (phase == InteractionPhase.focused ||
                      phase == InteractionPhase.hovered
                  ? tokens.borderStrong
                  : tokens.borderSubtle),
        width: tokens.borderWidth,
      ),
    ),
    contentColor: tokens.foreground,
    scale: phase == InteractionPhase.pressed ? 0.94 : 1.0,
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumRadioSelected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surfaceElevated,
      shape: BoxShape.circle,
      border: Border.all(
        color: phase == InteractionPhase.disabled
            ? _disabledBorder(tokens)
            : (phase == InteractionPhase.focused
                  ? tokens.foreground
                  : tokens.primary),
        width: tokens.borderWidth + 0.5,
      ),
    ),
    contentColor: phase == InteractionPhase.disabled
        ? _disabledFg(tokens)
        : tokens.primary,
    scale: phase == InteractionPhase.pressed ? 0.94 : 1.0,
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumRadioUnselected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surfaceElevated,
      shape: BoxShape.circle,
      border: Border.all(
        color: phase == InteractionPhase.disabled
            ? _disabledBorder(tokens)
            : (phase == InteractionPhase.focused ||
                      phase == InteractionPhase.hovered
                  ? tokens.borderStrong
                  : tokens.borderSubtle),
        width: tokens.borderWidth,
      ),
    ),
    contentColor: tokens.foregroundMuted,
    scale: phase == InteractionPhase.pressed ? 0.94 : 1.0,
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumSegmentTrack(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.canvas,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.borderSubtle, width: tokens.borderWidth),
    ),
    padding: const EdgeInsets.all(3.0),
    duration: Duration.zero,
  );
}

SurfaceProjection projectStadiumSegmentSelected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = phase == InteractionPhase.disabled
      ? _disabledBg(tokens)
      : tokens.primary;
  final Color fg = phase == InteractionPhase.disabled
      ? _disabledFg(tokens)
      : tokens.onPrimary;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius - 2.0),
      border: Border.all(
        color: phase == InteractionPhase.focused
            ? tokens.foreground
            : tokens.secondary,
        width: 1.0,
      ),
    ),
    contentColor: fg,
    textStyle: TextStyle(
      color: fg,
      fontSize: 12.0,
      fontWeight: FontWeight.w800,
      letterSpacing: 0.7,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumSegmentUnselected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = switch (phase) {
    InteractionPhase.hovered ||
    InteractionPhase.focused => tokens.surfaceElevated,
    InteractionPhase.pressed => tokens.surfacePressed,
    InteractionPhase.idle ||
    InteractionPhase.disabled => const Color(0x00000000),
  };
  final Color fg = phase == InteractionPhase.disabled
      ? _disabledFg(tokens)
      : tokens.foregroundMuted;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius - 2.0),
    ),
    contentColor: fg,
    textStyle: TextStyle(
      color: fg,
      fontSize: 12.0,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.6,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumSliderActiveTrack(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled
          ? _disabledFg(tokens)
          : tokens.primary,
      borderRadius: BorderRadius.circular(4.0),
    ),
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumSliderInactiveTrack(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.borderSubtle,
      borderRadius: BorderRadius.circular(4.0),
    ),
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumSliderThumb(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled
          ? _disabledFg(tokens)
          : tokens.secondary,
      shape: BoxShape.circle,
      border: Border.all(
        color: phase == InteractionPhase.focused
            ? tokens.foreground
            : tokens.onSecondary,
        width: tokens.borderWidth,
      ),
    ),
    scale: phase == InteractionPhase.pressed ? 1.12 : 1.0,
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumTextField(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color borderColor = switch (phase) {
    InteractionPhase.disabled => _disabledBorder(tokens),
    InteractionPhase.focused => tokens.secondary,
    InteractionPhase.hovered || InteractionPhase.pressed => tokens.borderStrong,
    InteractionPhase.idle => tokens.borderSubtle,
  };
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled
          ? _disabledBg(tokens)
          : tokens.surfaceElevated,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(
        color: borderColor,
        width: phase == InteractionPhase.focused
            ? tokens.borderWidth + 0.5
            : tokens.borderWidth,
      ),
    ),
    contentColor: phase == InteractionPhase.disabled
        ? _disabledFg(tokens)
        : tokens.foreground,
    textStyle: TextStyle(
      color: phase == InteractionPhase.disabled
          ? _disabledFg(tokens)
          : tokens.foreground,
      fontSize: 13.0,
      fontWeight: FontWeight.w500,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

(Color bg, Color fg) _odkColors(StadiumTokens tokens, StadiumOdkPhase phase) {
  return switch (phase) {
    StadiumOdkPhase.offense => (tokens.offense, tokens.onOffense),
    StadiumOdkPhase.defense => (tokens.defense, tokens.onDefense),
    StadiumOdkPhase.kicking => (tokens.kicking, tokens.onKicking),
    StadiumOdkPhase.returnUnit => (tokens.returnUnit, tokens.onReturnUnit),
  };
}

SurfaceProjection projectStadiumOdkActive(
  StadiumTokens tokens,
  StadiumOdkPhase phase,
) {
  final (Color bg, Color fg) = _odkColors(tokens, phase);
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: fg.withAlpha(220), width: tokens.borderWidth),
    ),
    contentColor: fg,
    textStyle: TextStyle(
      color: fg,
      fontSize: 12.0,
      fontWeight: FontWeight.w900,
      letterSpacing: 1.0,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    ),
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumOdkInactive(
  StadiumTokens tokens,
  StadiumOdkPhase phase,
) {
  final (Color phaseColor, Color _) = _odkColors(tokens, phase);
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surfaceElevated,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(
        color: phaseColor.withAlpha(140),
        width: tokens.borderWidth,
      ),
    ),
    contentColor: tokens.foreground,
    textStyle: TextStyle(
      color: tokens.foreground,
      fontSize: 12.0,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.9,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    ),
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumLiveStatus(
  StadiumTokens tokens,
  StadiumLiveStatus status,
) {
  final Color statusAccent = switch (status) {
    StadiumLiveStatus.offline => tokens.foregroundMuted,
    StadiumLiveStatus.syncing => tokens.warning,
    StadiumLiveStatus.live => tokens.success,
    StadiumLiveStatus.replay => tokens.info,
    StadiumLiveStatus.error => tokens.danger,
  };
  final bool highUrgency =
      status == StadiumLiveStatus.live || status == StadiumLiveStatus.error;
  final Color bg = highUrgency
      ? statusAccent.withAlpha(44)
      : tokens.surfaceElevated;
  final Color fg = status == StadiumLiveStatus.offline
      ? tokens.foregroundMuted
      : statusAccent;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(999.0),
      border: Border.all(
        color: status == StadiumLiveStatus.offline
            ? tokens.borderSubtle
            : statusAccent,
        width: tokens.borderWidth,
      ),
    ),
    contentColor: fg,
    textStyle: TextStyle(
      color: fg,
      fontSize: 11.0,
      fontWeight: FontWeight.w800,
      letterSpacing: 0.9,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    ),
    padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumTallyIndicator(
  StadiumTokens tokens,
  StadiumTallyState tally,
) {
  final Color tallyColor = switch (tally) {
    StadiumTallyState.inactive => tokens.foregroundMuted,
    StadiumTallyState.preview => tokens.success,
    StadiumTallyState.program => tokens.danger,
    StadiumTallyState.recording => tokens.danger,
  };
  final bool solidFill =
      tally == StadiumTallyState.program ||
      tally == StadiumTallyState.recording;
  final Color bg = solidFill
      ? tallyColor
      : (tally == StadiumTallyState.preview
            ? tallyColor.withAlpha(38)
            : tokens.surfaceElevated);
  final Color fg = solidFill
      ? StadiumTokens.contrastForegroundFor(tallyColor)
      : tallyColor;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(4.0),
      border: Border.all(
        color: tally == StadiumTallyState.inactive
            ? tokens.borderSubtle
            : tallyColor,
        width: tokens.borderWidth,
      ),
    ),
    contentColor: fg,
    textStyle: TextStyle(
      color: fg,
      fontSize: 11.0,
      fontWeight: FontWeight.w900,
      letterSpacing: 1.0,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    ),
    padding: const EdgeInsets.symmetric(horizontal: 9.0, vertical: 4.0),
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumScoreboard(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surfaceElevated,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.borderStrong, width: tokens.borderWidth),
    ),
    contentColor: tokens.foreground,
    textStyle: TextStyle(
      color: tokens.foreground,
      fontSize: 14.0,
      fontWeight: FontWeight.w800,
      letterSpacing: 0.6,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    ),
    padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
    duration: Duration.zero,
  );
}

SurfaceProjection projectStadiumPlayTag(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = switch (phase) {
    InteractionPhase.disabled => _disabledBg(tokens),
    InteractionPhase.pressed => tokens.surfacePressed,
    InteractionPhase.hovered || InteractionPhase.focused => _blend(
      tokens.surfaceElevated,
      tokens.primary,
      0.18,
    ),
    InteractionPhase.idle => tokens.surfaceElevated,
  };
  final Color fg = phase == InteractionPhase.disabled
      ? _disabledFg(tokens)
      : tokens.foreground;
  final Color border = switch (phase) {
    InteractionPhase.disabled => _disabledBorder(tokens),
    InteractionPhase.focused => tokens.primary,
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
      fontWeight: FontWeight.w800,
      letterSpacing: 0.8,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    ),
    padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
    scale: phase == InteractionPhase.pressed ? 0.96 : 1.0,
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}

SurfaceProjection projectStadiumPlayTagSelected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = switch (phase) {
    InteractionPhase.disabled => _disabledBg(tokens),
    InteractionPhase.pressed => _blend(tokens.primary, tokens.canvas, 0.18),
    InteractionPhase.hovered ||
    InteractionPhase.focused => _blend(tokens.primary, tokens.foreground, 0.12),
    InteractionPhase.idle => tokens.primary,
  };
  final Color fg = phase == InteractionPhase.disabled
      ? _disabledFg(tokens)
      : tokens.onPrimary;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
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
      fontWeight: FontWeight.w900,
      letterSpacing: 0.9,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    ),
    padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
    scale: phase == InteractionPhase.pressed ? 0.96 : 1.0,
    duration: _kStadiumDuration,
    curve: _kStadiumCurve,
  );
}
