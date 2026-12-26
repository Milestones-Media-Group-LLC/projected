import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../shapes/chronos_bracket_border.dart';
import '../tokens/chronos_tokens.dart';

/// Projects a [ChronosModal] container surface.
SurfaceProjection projectChronosModal(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: ShapeDecoration(
      color: tokens.surface,
      shape: const ChronosBracketBorder(asymmetric: true)
          .copyWith(side: BorderSide(color: tokens.borderBright, width: 1.5)),
    ),
    contentColor: tokens.foreground,
    textStyle: TextStyle(
      fontFamily: 'monospace',
      color: tokens.foreground,
      fontSize: 13,
      height: 1.4,
    ),
    padding: const EdgeInsets.all(20),
  );
}

/// Projects a [ChronosSideSheet] container surface.
SurfaceProjection projectChronosSideSheet(
  ChronosTokens tokens,
  InteractionPhase phase, {
  ProjectedSheetSide side = ProjectedSheetSide.right,
}) {
  final accentBorder = BorderSide(color: tokens.borderBright, width: 2.0);
  final border = side == ProjectedSheetSide.left
      ? Border(right: accentBorder)
      : Border(left: accentBorder);

  return SurfaceProjection(
    decoration: BoxDecoration(color: tokens.surface, border: border),
    contentColor: tokens.foreground,
    textStyle: TextStyle(
      fontFamily: 'monospace',
      color: tokens.foreground,
      fontSize: 13,
      height: 1.4,
    ),
    padding: const EdgeInsets.all(20),
  );
}

/// Projects a [ChronosBottomSheet] container surface.
SurfaceProjection projectChronosBottomSheet(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surface,
      border: Border(top: BorderSide(color: tokens.borderBright, width: 2.0)),
    ),
    contentColor: tokens.foreground,
    textStyle: TextStyle(
      fontFamily: 'monospace',
      color: tokens.foreground,
      fontSize: 13,
      height: 1.4,
    ),
    padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
  );
}
