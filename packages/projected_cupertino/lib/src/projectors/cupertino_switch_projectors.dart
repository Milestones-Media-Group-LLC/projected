import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';

/// Projects a selected Cupertino switch track for [tokens] and [phase].
SurfaceProjection projectCupertinoSwitchTrackSelected(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final color = switch (phase) {
    InteractionPhase.disabled => tokens.primary.withAlpha((255 * 0.38).round()),
    _ => tokens.primary,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(16.0),
    ),
    contentColor: tokens.onPrimary,
    padding: EdgeInsets.zero,
  );
}

/// Projects an unselected Cupertino switch track for [tokens] and [phase].
SurfaceProjection projectCupertinoSwitchTrackUnselected(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final color = switch (phase) {
    InteractionPhase.disabled => tokens.background.withAlpha(
      (255 * 0.12).round(),
    ),
    _ => const Color(0xFFE9E9EA), // Standard iOS default track color
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(16.0),
    ),
    contentColor: tokens.onBackground,
    padding: EdgeInsets.zero,
  );
}

/// Projects the thumb of a Cupertino switch for [tokens] and [phase].
SurfaceProjection projectCupertinoSwitchThumb(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: const Color(0xFFFFFFFF),
      borderRadius: BorderRadius.circular(14.0),
      boxShadow: const [
        BoxShadow(
          color: Color(0x33000000),
          blurRadius: 4.0,
          offset: Offset(0, 3),
        ),
        BoxShadow(
          color: Color(0x0F000000),
          blurRadius: 1.0,
          offset: Offset(0, 1),
        ),
      ],
    ),
    contentColor: const Color(0xFF000000),
    padding: EdgeInsets.zero,
    scale: phase == InteractionPhase.pressed ? 0.8 : 1.0,
    duration: const Duration(milliseconds: 100),
  );
}
