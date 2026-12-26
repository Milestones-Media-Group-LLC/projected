import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../pack/stadium_slots.dart';
import '../tokens/stadium_tokens.dart';
import 'stadium_projector_helpers.dart';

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
    duration: kStadiumDuration,
    curve: kStadiumCurve,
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
    duration: kStadiumDuration,
    curve: kStadiumCurve,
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
    duration: kStadiumDuration,
    curve: kStadiumCurve,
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
    duration: kStadiumDuration,
    curve: kStadiumCurve,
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
    InteractionPhase.disabled => stadiumDisabledBg(tokens),
    InteractionPhase.pressed => tokens.surfacePressed,
    InteractionPhase.hovered || InteractionPhase.focused => stadiumBlend(
      tokens.surfaceElevated,
      tokens.primary,
      0.18,
    ),
    InteractionPhase.idle => tokens.surfaceElevated,
  };
  final Color fg = phase == InteractionPhase.disabled
      ? stadiumDisabledFg(tokens)
      : tokens.foreground;
  final Color border = switch (phase) {
    InteractionPhase.disabled => stadiumDisabledBorder(tokens),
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
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}

SurfaceProjection projectStadiumPlayTagSelected(
  StadiumTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = switch (phase) {
    InteractionPhase.disabled => stadiumDisabledBg(tokens),
    InteractionPhase.pressed => stadiumBlend(
      tokens.primary,
      tokens.canvas,
      0.18,
    ),
    InteractionPhase.hovered || InteractionPhase.focused => stadiumBlend(
      tokens.primary,
      tokens.foreground,
      0.12,
    ),
    InteractionPhase.idle => tokens.primary,
  };
  final Color fg = phase == InteractionPhase.disabled
      ? stadiumDisabledFg(tokens)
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
    duration: kStadiumDuration,
    curve: kStadiumCurve,
  );
}
