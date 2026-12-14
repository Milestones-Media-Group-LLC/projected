import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/chronos_tokens.dart';
import '../shapes/chronos_bracket_border.dart';

SurfaceProjection projectChronosButton(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  const TextStyle baseTextStyle = TextStyle(
    fontFamily: 'monospace',
    fontWeight: FontWeight.w600,
    fontSize: 14.0,
    letterSpacing: 1.2,
  );

  switch (phase) {
    case InteractionPhase.idle:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: tokens.surface,
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.borderMuted, width: 1.0),
          ),
        ),
        textStyle: baseTextStyle.copyWith(color: tokens.foreground),
        contentColor: tokens.foreground,
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      );

    case InteractionPhase.hovered:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: Color.alphaBlend(
            tokens.accent.withValues(
              alpha: 0.15,
            ), // ignore: deprecated_member_use
            tokens.surface,
          ),
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.borderBright, width: 1.0),
          ),
        ),
        textStyle: baseTextStyle.copyWith(color: tokens.foreground),
        contentColor: tokens.foreground,
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      );

    case InteractionPhase.pressed:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: tokens.accent,
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.borderBright, width: 1.0),
          ),
        ),
        textStyle: baseTextStyle.copyWith(color: tokens.background),
        contentColor: tokens.background,
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        scale: 0.97,
        duration: const Duration(milliseconds: 50),
      );

    case InteractionPhase.focused:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: tokens.surface,
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.borderBright, width: 2.0),
          ),
        ),
        textStyle: baseTextStyle.copyWith(color: tokens.foreground),
        contentColor: tokens.foreground,
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      );

    case InteractionPhase.disabled:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: tokens.surface.withValues(
            alpha: 0.35,
          ), // ignore: deprecated_member_use
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(
              color: tokens.borderMuted.withValues(alpha: 0.35),
              width: 1.0,
            ), // ignore: deprecated_member_use
          ),
        ),
        textStyle: baseTextStyle.copyWith(
          color: tokens.foregroundMuted.withValues(alpha: 0.35),
        ), // ignore: deprecated_member_use
        contentColor: tokens.foregroundMuted.withValues(
          alpha: 0.35,
        ), // ignore: deprecated_member_use
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        scale: 1.0,
      );
  }
}
