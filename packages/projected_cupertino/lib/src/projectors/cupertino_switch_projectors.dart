import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';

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

SurfaceProjection projectCupertinoSwitchTrackUnselected(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final isDark = tokens.background.computeLuminance() < 0.5;
  final color = switch (phase) {
    InteractionPhase.disabled => tokens.onBackground.withAlpha(
      (255 * 0.14).round(),
    ),
    _ => isDark ? const Color(0xFF39393D) : const Color(0xFFE9E9EA),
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
