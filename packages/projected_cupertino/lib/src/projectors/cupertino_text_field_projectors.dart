import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';

SurfaceProjection projectCupertinoTextField(
  CupertinoTokens tokens,
  InteractionPhase state,
) {
  final isDark = tokens.background.computeLuminance() < 0.5;
  final alpha = state == InteractionPhase.disabled ? 0.5 : 1.0;
  final fillColor = isDark ? const Color(0xFF1C1C1E) : CupertinoColors.white;
  final borderColor = switch (state) {
    InteractionPhase.focused => tokens.primary,
    _ =>
      (isDark ? const Color(0xFF38383A) : CupertinoColors.systemGrey4)
          .withValues(alpha: alpha),
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: fillColor.withValues(alpha: alpha),
      border: Border.all(
        color: borderColor,
        width: state == InteractionPhase.focused ? 1.5 : 1.0,
      ),
      borderRadius: BorderRadius.circular(8.0),
    ),
    textStyle: TextStyle(
      color: tokens.onBackground.withValues(alpha: alpha),
      fontSize: 17.0,
      letterSpacing: -0.41,
      height: 1.29,
    ),
    contentColor: tokens.onBackground.withValues(alpha: alpha),
    padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10.0),
  );
}
