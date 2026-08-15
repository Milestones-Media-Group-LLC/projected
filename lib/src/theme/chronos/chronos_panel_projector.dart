import 'package:flutter/widgets.dart';
import '../../core/state/standard_interaction_phase.dart';
import '../../core/projections/surface_projection.dart';
import 'chronos_tokens.dart';
import 'chronos_bracket_border.dart';

SurfaceProjection projectChronosPanel(ChronosTokens tokens, InteractionPhase phase) {
  const TextStyle baseTextStyle = TextStyle(
    fontFamily: 'monospace',
    fontWeight: FontWeight.normal,
    fontSize: 12.0,
    letterSpacing: 1.0,
  );

  return SurfaceProjection(
    decoration: ShapeDecoration(
      color: tokens.surfaceVariant,
      shape: const ChronosBracketBorder(asymmetric: true).copyWith(
        side: BorderSide(color: tokens.borderMuted, width: 1.0),
      ),
    ),
    textStyle: baseTextStyle.copyWith(color: tokens.foregroundMuted),
    contentColor: tokens.foregroundMuted,
    padding: const EdgeInsets.all(16.0),
  );
}
