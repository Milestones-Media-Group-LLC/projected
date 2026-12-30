import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';

/// Projects a selected Cupertino radio surface for [tokens] and [phase].
SurfaceProjection projectCupertinoRadioSelected(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final color = switch (phase) {
    InteractionPhase.disabled => tokens.primary.withAlpha((255 * 0.38).round()),
    _ => tokens.primary,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    contentColor: const Color(0xFFFFFFFF),
    padding: EdgeInsets.zero,
    scale: phase == InteractionPhase.pressed ? 0.9 : 1.0,
    duration: const Duration(milliseconds: 100),
  );
}

/// Projects an unselected Cupertino radio surface for [tokens] and [phase].
SurfaceProjection projectCupertinoRadioUnselected(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final borderColor = switch (phase) {
    InteractionPhase.disabled => const Color(
      0xFFE9E9EA,
    ).withAlpha((255 * 0.38).round()),
    _ => const Color(0xFFC7C7CC), // iOS unselected gray
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: const Color(0x00000000),
      shape: BoxShape.circle,
      border: Border.all(color: borderColor, width: 1.5),
    ),
    contentColor: const Color(0x00000000), // Invisible inner check/dot
    padding: EdgeInsets.zero,
    scale: phase == InteractionPhase.pressed ? 0.9 : 1.0,
    duration: const Duration(milliseconds: 100),
  );
}
