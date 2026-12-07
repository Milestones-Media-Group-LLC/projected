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

const TextStyle _chronosButtonBaseTextStyle = TextStyle(
  fontFamily: 'monospace',
  fontWeight: FontWeight.w600,
  fontSize: 14.0,
  letterSpacing: 1.2,
);

SurfaceProjection projectChronosFilledButton(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  final int disabledAlpha = (255 * 0.35).round();
  const EdgeInsets padding = EdgeInsets.symmetric(
    horizontal: 16.0,
    vertical: 8.0,
  );

  switch (phase) {
    case InteractionPhase.idle:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: tokens.accent,
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.borderBright, width: 1.0),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.background,
        ),
        contentColor: tokens.background,
        padding: padding,
      );

    case InteractionPhase.hovered:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: Color.alphaBlend(
            tokens.foreground.withAlpha((255 * 0.16).round()),
            tokens.accent,
          ),
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.foreground, width: 1.0),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.background,
        ),
        contentColor: tokens.background,
        padding: padding,
      );

    case InteractionPhase.pressed:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: tokens.accentSecondary,
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.foreground, width: 1.5),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.background,
        ),
        contentColor: tokens.background,
        padding: padding,
        scale: 0.97,
        duration: const Duration(milliseconds: 50),
      );

    case InteractionPhase.focused:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: tokens.accent,
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.foreground, width: 2.0),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.background,
        ),
        contentColor: tokens.background,
        padding: padding,
      );

    case InteractionPhase.disabled:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: tokens.accent.withAlpha(disabledAlpha),
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(
              color: tokens.borderMuted.withAlpha(disabledAlpha),
              width: 1.0,
            ),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.foregroundMuted.withAlpha(disabledAlpha),
        ),
        contentColor: tokens.foregroundMuted.withAlpha(disabledAlpha),
        padding: padding,
      );
  }
}

SurfaceProjection projectChronosGhostButton(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  final int disabledAlpha = (255 * 0.35).round();
  const EdgeInsets padding = EdgeInsets.symmetric(
    horizontal: 16.0,
    vertical: 8.0,
  );

  switch (phase) {
    case InteractionPhase.idle:
      return SurfaceProjection(
        decoration: const ShapeDecoration(
          color: Color(0x00000000),
          shape: ChronosBracketBorder(),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.foreground,
        ),
        contentColor: tokens.foreground,
        padding: padding,
      );

    case InteractionPhase.hovered:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: Color.alphaBlend(
            tokens.accent.withAlpha((255 * 0.14).round()),
            tokens.surface,
          ),
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.borderMuted, width: 1.0),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.foreground,
        ),
        contentColor: tokens.foreground,
        padding: padding,
      );

    case InteractionPhase.pressed:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: Color.alphaBlend(
            tokens.accent.withAlpha((255 * 0.28).round()),
            tokens.surface,
          ),
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.borderBright, width: 1.0),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.foreground,
        ),
        contentColor: tokens.foreground,
        padding: padding,
        scale: 0.97,
        duration: const Duration(milliseconds: 50),
      );

    case InteractionPhase.focused:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: tokens.surface.withAlpha((255 * 0.5).round()),
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.borderBright, width: 1.5),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.foreground,
        ),
        contentColor: tokens.foreground,
        padding: padding,
      );

    case InteractionPhase.disabled:
      return SurfaceProjection(
        decoration: const ShapeDecoration(
          color: Color(0x00000000),
          shape: ChronosBracketBorder(),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.foregroundMuted.withAlpha(disabledAlpha),
        ),
        contentColor: tokens.foregroundMuted.withAlpha(disabledAlpha),
        padding: padding,
      );
  }
}

SurfaceProjection projectChronosDangerButton(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  final int disabledAlpha = (255 * 0.35).round();
  const EdgeInsets padding = EdgeInsets.symmetric(
    horizontal: 16.0,
    vertical: 8.0,
  );

  switch (phase) {
    case InteractionPhase.idle:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: Color.alphaBlend(
            tokens.accentDanger.withAlpha((255 * 0.14).round()),
            tokens.surface,
          ),
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.accentDanger, width: 1.0),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.accentDanger,
        ),
        contentColor: tokens.accentDanger,
        padding: padding,
      );

    case InteractionPhase.hovered:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: Color.alphaBlend(
            tokens.accentDanger.withAlpha((255 * 0.28).round()),
            tokens.surface,
          ),
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.accentDanger, width: 1.5),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.foreground,
        ),
        contentColor: tokens.foreground,
        padding: padding,
      );

    case InteractionPhase.pressed:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: tokens.accentDanger,
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.foreground, width: 1.5),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.background,
        ),
        contentColor: tokens.background,
        padding: padding,
        scale: 0.97,
        duration: const Duration(milliseconds: 50),
      );

    case InteractionPhase.focused:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: Color.alphaBlend(
            tokens.accentDanger.withAlpha((255 * 0.22).round()),
            tokens.surface,
          ),
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.accentDanger, width: 2.0),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.accentDanger,
        ),
        contentColor: tokens.accentDanger,
        padding: padding,
      );

    case InteractionPhase.disabled:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: tokens.surface.withAlpha(disabledAlpha),
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(
              color: tokens.accentDanger.withAlpha(disabledAlpha),
              width: 1.0,
            ),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.foregroundMuted.withAlpha(disabledAlpha),
        ),
        contentColor: tokens.foregroundMuted.withAlpha(disabledAlpha),
        padding: padding,
      );
  }
}

SurfaceProjection projectChronosSelectedButton(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  final int disabledAlpha = (255 * 0.35).round();
  const EdgeInsets padding = EdgeInsets.symmetric(
    horizontal: 16.0,
    vertical: 8.0,
  );

  switch (phase) {
    case InteractionPhase.idle:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: Color.alphaBlend(
            tokens.accent.withAlpha((255 * 0.28).round()),
            tokens.surface,
          ),
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.borderBright, width: 1.5),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.foreground,
        ),
        contentColor: tokens.foreground,
        padding: padding,
      );

    case InteractionPhase.hovered:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: Color.alphaBlend(
            tokens.accent.withAlpha((255 * 0.38).round()),
            tokens.surface,
          ),
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.foreground, width: 1.5),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.foreground,
        ),
        contentColor: tokens.foreground,
        padding: padding,
      );

    case InteractionPhase.pressed:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: tokens.accent,
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.borderBright, width: 1.5),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.background,
        ),
        contentColor: tokens.background,
        padding: padding,
        scale: 0.97,
        duration: const Duration(milliseconds: 50),
      );

    case InteractionPhase.focused:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: Color.alphaBlend(
            tokens.accent.withAlpha((255 * 0.32).round()),
            tokens.surface,
          ),
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(color: tokens.borderBright, width: 2.0),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.foreground,
        ),
        contentColor: tokens.foreground,
        padding: padding,
      );

    case InteractionPhase.disabled:
      return SurfaceProjection(
        decoration: ShapeDecoration(
          color: tokens.surface.withAlpha(disabledAlpha),
          shape: const ChronosBracketBorder().copyWith(
            side: BorderSide(
              color: tokens.borderBright.withAlpha(disabledAlpha),
              width: 1.5,
            ),
          ),
        ),
        textStyle: _chronosButtonBaseTextStyle.copyWith(
          color: tokens.foregroundMuted.withAlpha(disabledAlpha),
        ),
        contentColor: tokens.foregroundMuted.withAlpha(disabledAlpha),
        padding: padding,
      );
  }
}

SurfaceProjection projectChronosIconButton(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  final SurfaceProjection base = projectChronosButton(tokens, phase);
  return SurfaceProjection(
    decoration: base.decoration,
    textStyle: base.textStyle,
    contentColor: base.contentColor,
    padding: const EdgeInsets.all(10.0),
    scale: base.scale,
    duration: base.duration,
    curve: base.curve,
  );
}

SurfaceProjection projectChronosIconButtonSelected(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  final SurfaceProjection base = projectChronosSelectedButton(tokens, phase);
  return SurfaceProjection(
    decoration: base.decoration,
    textStyle: base.textStyle,
    contentColor: base.contentColor,
    padding: const EdgeInsets.all(10.0),
    scale: base.scale,
    duration: base.duration,
    curve: base.curve,
  );
}

SurfaceProjection projectChronosIconButtonDanger(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  final SurfaceProjection base = projectChronosDangerButton(tokens, phase);
  return SurfaceProjection(
    decoration: base.decoration,
    textStyle: base.textStyle,
    contentColor: base.contentColor,
    padding: const EdgeInsets.all(10.0),
    scale: base.scale,
    duration: base.duration,
    curve: base.curve,
  );
}
