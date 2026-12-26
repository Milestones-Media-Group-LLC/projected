import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/stadium_tokens.dart';
import 'stadium_projector_helpers.dart';

SurfaceProjection projectStadiumSwitchTrackSelected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = phase == InteractionPhase.disabled
      ? stadiumDisabledBg(tokens)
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
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumSwitchTrackUnselected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = phase == InteractionPhase.disabled
      ? stadiumDisabledBg(tokens)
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
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumSwitchThumbSelected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled
          ? stadiumDisabledFg(tokens)
          : tokens.onPrimary,
      borderRadius: BorderRadius.circular(4.0),
    ),
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumSwitchThumbUnselected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled
          ? stadiumDisabledFg(tokens)
          : tokens.foregroundMuted,
      borderRadius: BorderRadius.circular(4.0),
    ),
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumCheckboxSelected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled
          ? stadiumDisabledBg(tokens)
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
        ? stadiumDisabledFg(tokens)
        : tokens.onPrimary,
    scale: phase == InteractionPhase.pressed ? 0.94 : 1.0,
    duration: kStadiumDuration,
    curve: kStadiumCurve,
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
            ? stadiumDisabledBorder(tokens)
            : (phase == InteractionPhase.focused ||
                      phase == InteractionPhase.hovered
                  ? tokens.borderStrong
                  : tokens.borderSubtle),
        width: tokens.borderWidth,
      ),
    ),
    contentColor: tokens.foreground,
    scale: phase == InteractionPhase.pressed ? 0.94 : 1.0,
    duration: kStadiumDuration,
    curve: kStadiumCurve,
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
            ? stadiumDisabledBorder(tokens)
            : (phase == InteractionPhase.focused
                  ? tokens.foreground
                  : tokens.primary),
        width: tokens.borderWidth + 0.5,
      ),
    ),
    contentColor: phase == InteractionPhase.disabled
        ? stadiumDisabledFg(tokens)
        : tokens.primary,
    scale: phase == InteractionPhase.pressed ? 0.94 : 1.0,
    duration: kStadiumDuration,
    curve: kStadiumCurve,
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
            ? stadiumDisabledBorder(tokens)
            : (phase == InteractionPhase.focused ||
                      phase == InteractionPhase.hovered
                  ? tokens.borderStrong
                  : tokens.borderSubtle),
        width: tokens.borderWidth,
      ),
    ),
    contentColor: tokens.foregroundMuted,
    scale: phase == InteractionPhase.pressed ? 0.94 : 1.0,
    duration: kStadiumDuration,
    curve: kStadiumCurve,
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
      ? stadiumDisabledBg(tokens)
      : tokens.primary;
  final Color fg = phase == InteractionPhase.disabled
      ? stadiumDisabledFg(tokens)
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
    duration: kStadiumDuration,
    curve: kStadiumCurve,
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
      ? stadiumDisabledFg(tokens)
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
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumSliderActiveTrack(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled
          ? stadiumDisabledFg(tokens)
          : tokens.primary,
      borderRadius: BorderRadius.circular(4.0),
    ),
    duration: kStadiumDuration,
    curve: kStadiumCurve,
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
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumSliderThumb(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled
          ? stadiumDisabledFg(tokens)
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
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumTextField(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color borderColor = switch (phase) {
    InteractionPhase.disabled => stadiumDisabledBorder(tokens),
    InteractionPhase.focused => tokens.secondary,
    InteractionPhase.hovered || InteractionPhase.pressed => tokens.borderStrong,
    InteractionPhase.idle => tokens.borderSubtle,
  };
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled
          ? stadiumDisabledBg(tokens)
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
        ? stadiumDisabledFg(tokens)
        : tokens.foreground,
    textStyle: TextStyle(
      color: phase == InteractionPhase.disabled
          ? stadiumDisabledFg(tokens)
          : tokens.foreground,
      fontSize: 13.0,
      fontWeight: FontWeight.w500,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}
