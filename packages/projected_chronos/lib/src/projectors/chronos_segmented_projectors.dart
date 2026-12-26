import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/chronos_tokens.dart';

const TextStyle _segmentTextStyle = TextStyle(
  fontFamily: 'monospace',
  fontWeight: FontWeight.w700,
  fontSize: 12.0,
  letterSpacing: 0.8,
);

/// Projects an active segment surface inside [ChronosSegmentedControl].
SurfaceProjection projectChronosSegmentSelected(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  final int disabledAlpha = (255 * 0.35).round();
  const EdgeInsets padding = EdgeInsets.symmetric(
    horizontal: 12.0,
    vertical: 6.0,
  );

  switch (phase) {
    case InteractionPhase.idle:
      return SurfaceProjection(
        decoration: BoxDecoration(
          color: tokens.accent,
          borderRadius: BorderRadius.circular(3.0),
          border: Border.all(color: tokens.borderBright, width: 1.0),
        ),
        textStyle: _segmentTextStyle.copyWith(color: tokens.background),
        contentColor: tokens.background,
        padding: padding,
      );

    case InteractionPhase.hovered:
      return SurfaceProjection(
        decoration: BoxDecoration(
          color: Color.alphaBlend(
            tokens.foreground.withAlpha((255 * 0.14).round()),
            tokens.accent,
          ),
          borderRadius: BorderRadius.circular(3.0),
          border: Border.all(color: tokens.foreground, width: 1.0),
        ),
        textStyle: _segmentTextStyle.copyWith(color: tokens.background),
        contentColor: tokens.background,
        padding: padding,
      );

    case InteractionPhase.pressed:
      return SurfaceProjection(
        decoration: BoxDecoration(
          color: tokens.accentSecondary,
          borderRadius: BorderRadius.circular(3.0),
          border: Border.all(color: tokens.foreground, width: 1.0),
        ),
        textStyle: _segmentTextStyle.copyWith(color: tokens.background),
        contentColor: tokens.background,
        padding: padding,
        scale: 0.98,
        duration: const Duration(milliseconds: 50),
      );

    case InteractionPhase.focused:
      return SurfaceProjection(
        decoration: BoxDecoration(
          color: tokens.accent,
          borderRadius: BorderRadius.circular(3.0),
          border: Border.all(color: tokens.foreground, width: 1.5),
        ),
        textStyle: _segmentTextStyle.copyWith(color: tokens.background),
        contentColor: tokens.background,
        padding: padding,
      );

    case InteractionPhase.disabled:
      return SurfaceProjection(
        decoration: BoxDecoration(
          color: tokens.accent.withAlpha(disabledAlpha),
          borderRadius: BorderRadius.circular(3.0),
          border: Border.all(
            color: tokens.borderMuted.withAlpha(disabledAlpha),
            width: 1.0,
          ),
        ),
        textStyle: _segmentTextStyle.copyWith(
          color: tokens.foregroundMuted.withAlpha(disabledAlpha),
        ),
        contentColor: tokens.foregroundMuted.withAlpha(disabledAlpha),
        padding: padding,
      );
  }
}

/// Projects an inactive segment surface inside [ChronosSegmentedControl].
SurfaceProjection projectChronosSegmentUnselected(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  final int disabledAlpha = (255 * 0.35).round();
  const EdgeInsets padding = EdgeInsets.symmetric(
    horizontal: 12.0,
    vertical: 6.0,
  );

  switch (phase) {
    case InteractionPhase.idle:
      return SurfaceProjection(
        decoration: BoxDecoration(
          color: tokens.surfaceVariant.withAlpha((255 * 0.45).round()),
          borderRadius: BorderRadius.circular(3.0),
          border: Border.all(color: const Color(0x00000000), width: 1.0),
        ),
        textStyle: _segmentTextStyle.copyWith(color: tokens.foregroundMuted),
        contentColor: tokens.foregroundMuted,
        padding: padding,
      );

    case InteractionPhase.hovered:
      return SurfaceProjection(
        decoration: BoxDecoration(
          color: Color.alphaBlend(
            tokens.accent.withAlpha((255 * 0.14).round()),
            tokens.surfaceVariant,
          ),
          borderRadius: BorderRadius.circular(3.0),
          border: Border.all(color: tokens.borderMuted, width: 1.0),
        ),
        textStyle: _segmentTextStyle.copyWith(color: tokens.foreground),
        contentColor: tokens.foreground,
        padding: padding,
      );

    case InteractionPhase.pressed:
      return SurfaceProjection(
        decoration: BoxDecoration(
          color: Color.alphaBlend(
            tokens.accent.withAlpha((255 * 0.25).round()),
            tokens.surfaceVariant,
          ),
          borderRadius: BorderRadius.circular(3.0),
          border: Border.all(color: tokens.borderBright, width: 1.0),
        ),
        textStyle: _segmentTextStyle.copyWith(color: tokens.foreground),
        contentColor: tokens.foreground,
        padding: padding,
        scale: 0.98,
        duration: const Duration(milliseconds: 50),
      );

    case InteractionPhase.focused:
      return SurfaceProjection(
        decoration: BoxDecoration(
          color: tokens.surfaceVariant,
          borderRadius: BorderRadius.circular(3.0),
          border: Border.all(color: tokens.borderBright, width: 1.5),
        ),
        textStyle: _segmentTextStyle.copyWith(color: tokens.foreground),
        contentColor: tokens.foreground,
        padding: padding,
      );

    case InteractionPhase.disabled:
      return SurfaceProjection(
        decoration: BoxDecoration(
          color: tokens.surface.withAlpha(disabledAlpha),
          borderRadius: BorderRadius.circular(3.0),
          border: Border.all(color: const Color(0x00000000), width: 1.0),
        ),
        textStyle: _segmentTextStyle.copyWith(
          color: tokens.foregroundMuted.withAlpha(disabledAlpha),
        ),
        contentColor: tokens.foregroundMuted.withAlpha(disabledAlpha),
        padding: padding,
      );
  }
}
