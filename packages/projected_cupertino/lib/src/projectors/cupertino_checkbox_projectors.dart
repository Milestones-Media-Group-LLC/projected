import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';

/// Projects a selected Cupertino checkbox surface for [tokens] and [state].
SurfaceProjection projectCupertinoCheckboxSelected(
  CupertinoTokens tokens,
  InteractionPhase state,
) {
  final alpha = switch (state) {
    InteractionPhase.disabled => 0.3,
    InteractionPhase.pressed => 0.8,
    _ => 1.0,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.primary.withValues(alpha: alpha),
      shape: BoxShape.circle, // Cupertino often uses circle for check/radio depending on context, or rounded rect
    ),
    contentColor: tokens.onPrimary,
    textStyle: const TextStyle(),
    padding: EdgeInsets.zero,
  );
}

/// Projects an unselected Cupertino checkbox surface for [tokens] and [state].
SurfaceProjection projectCupertinoCheckboxUnselected(
  CupertinoTokens tokens,
  InteractionPhase state,
) {
  final alpha = switch (state) {
    InteractionPhase.disabled => 0.1,
    InteractionPhase.pressed => 0.15,
    _ => 0.2, // standard Cupertino unselected fill
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.onBackground.withValues(alpha: alpha),
      shape: BoxShape.circle,
    ),
    contentColor: const Color(0x00000000), // Transparent icon when unselected
    textStyle: const TextStyle(),
    padding: EdgeInsets.zero,
  );
}
