import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/chronos_tokens.dart';
import '../shapes/chronos_bracket_border.dart';

/// Projects a primary [ChronosPanel] container surface.
SurfaceProjection projectChronosPanel(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  const TextStyle baseTextStyle = TextStyle(
    fontFamily: 'monospace',
    fontWeight: FontWeight.normal,
    fontSize: 12.0,
    letterSpacing: 1.0,
  );

  return SurfaceProjection(
    decoration: ShapeDecoration(
      color: tokens.surfaceVariant,
      shape: const ChronosBracketBorder(asymmetric: true)
          .copyWith(side: BorderSide(color: tokens.borderMuted, width: 1.0)),
    ),
    textStyle: baseTextStyle.copyWith(color: tokens.foregroundMuted),
    contentColor: tokens.foregroundMuted,
    padding: const EdgeInsets.all(16.0),
  );
}

/// Projects an elevated Chronos card container surface.
SurfaceProjection projectChronosCard(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  const TextStyle cardTextStyle = TextStyle(
    fontFamily: 'monospace',
    fontWeight: FontWeight.normal,
    fontSize: 13.0,
  );

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surface,
      borderRadius: BorderRadius.circular(8.0),
      border: Border.all(color: tokens.borderMuted, width: 1.0),
    ),
    textStyle: cardTextStyle.copyWith(color: tokens.foreground),
    contentColor: tokens.foreground,
    padding: const EdgeInsets.all(16.0),
  );
}
