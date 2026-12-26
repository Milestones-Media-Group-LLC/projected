import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../shapes/chronos_bracket_border.dart';
import '../tokens/chronos_tokens.dart';

const TextStyle _chronosButtonBaseTextStyle = TextStyle(
  fontFamily: 'monospace',
  fontWeight: FontWeight.w600,
  fontSize: 14.0,
  letterSpacing: 1.2,
);

const EdgeInsets _chronosButtonPadding = EdgeInsets.symmetric(
  horizontal: 16.0,
  vertical: 8.0,
);

const int _kDisabledAlpha = 89; // (255 * 0.35).round()

SurfaceProjection _chronosButtonSurface({
  required Color fill,
  required Color foreground,
  BorderSide? borderSide,
  bool pressed = false,
}) {
  final OutlinedBorder shape = borderSide == null
      ? const ChronosBracketBorder()
      : const ChronosBracketBorder().copyWith(side: borderSide);
  return SurfaceProjection(
    decoration: ShapeDecoration(color: fill, shape: shape),
    textStyle: _chronosButtonBaseTextStyle.copyWith(color: foreground),
    contentColor: foreground,
    padding: _chronosButtonPadding,
    scale: pressed ? 0.97 : 1.0,
    duration: pressed
        ? const Duration(milliseconds: 50)
        : const Duration(milliseconds: 200),
  );
}

/// Projects an outlined Chronos button surface for [phase].
SurfaceProjection projectChronosButton(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  return switch (phase) {
    InteractionPhase.idle => _chronosButtonSurface(
      fill: tokens.surface,
      foreground: tokens.foreground,
      borderSide: BorderSide(color: tokens.borderMuted, width: 1.0),
    ),
    InteractionPhase.hovered => _chronosButtonSurface(
      fill: Color.alphaBlend(
        tokens.accent.withValues(alpha: 0.15),
        tokens.surface,
      ),
      foreground: tokens.foreground,
      borderSide: BorderSide(color: tokens.borderBright, width: 1.0),
    ),
    InteractionPhase.pressed => _chronosButtonSurface(
      fill: tokens.accent,
      foreground: tokens.background,
      borderSide: BorderSide(color: tokens.borderBright, width: 1.0),
      pressed: true,
    ),
    InteractionPhase.focused => _chronosButtonSurface(
      fill: tokens.surface,
      foreground: tokens.foreground,
      borderSide: BorderSide(color: tokens.borderBright, width: 2.0),
    ),
    InteractionPhase.disabled => _chronosButtonSurface(
      fill: tokens.surface.withValues(alpha: 0.35),
      foreground: tokens.foregroundMuted.withValues(alpha: 0.35),
      borderSide: BorderSide(
        color: tokens.borderMuted.withValues(alpha: 0.35),
        width: 1.0,
      ),
    ),
  };
}

/// Projects a filled primary Chronos button surface for [phase].
SurfaceProjection projectChronosFilledButton(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  return switch (phase) {
    InteractionPhase.idle => _chronosButtonSurface(
      fill: tokens.accent,
      foreground: tokens.background,
      borderSide: BorderSide(color: tokens.borderBright, width: 1.0),
    ),
    InteractionPhase.hovered => _chronosButtonSurface(
      fill: Color.alphaBlend(
        tokens.foreground.withAlpha((255 * 0.16).round()),
        tokens.accent,
      ),
      foreground: tokens.background,
      borderSide: BorderSide(color: tokens.foreground, width: 1.0),
    ),
    InteractionPhase.pressed => _chronosButtonSurface(
      fill: tokens.accentSecondary,
      foreground: tokens.background,
      borderSide: BorderSide(color: tokens.foreground, width: 1.5),
      pressed: true,
    ),
    InteractionPhase.focused => _chronosButtonSurface(
      fill: tokens.accent,
      foreground: tokens.background,
      borderSide: BorderSide(color: tokens.foreground, width: 2.0),
    ),
    InteractionPhase.disabled => _chronosButtonSurface(
      fill: tokens.accent.withAlpha(_kDisabledAlpha),
      foreground: tokens.foregroundMuted.withAlpha(_kDisabledAlpha),
      borderSide: BorderSide(
        color: tokens.borderMuted.withAlpha(_kDisabledAlpha),
        width: 1.0,
      ),
    ),
  };
}

/// Projects a borderless ghost Chronos button surface for [phase].
SurfaceProjection projectChronosGhostButton(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  return switch (phase) {
    InteractionPhase.idle => _chronosButtonSurface(
      fill: const Color(0x00000000),
      foreground: tokens.foreground,
    ),
    InteractionPhase.hovered => _chronosButtonSurface(
      fill: Color.alphaBlend(
        tokens.accent.withAlpha((255 * 0.14).round()),
        tokens.surface,
      ),
      foreground: tokens.foreground,
      borderSide: BorderSide(color: tokens.borderMuted, width: 1.0),
    ),
    InteractionPhase.pressed => _chronosButtonSurface(
      fill: Color.alphaBlend(
        tokens.accent.withAlpha((255 * 0.28).round()),
        tokens.surface,
      ),
      foreground: tokens.foreground,
      borderSide: BorderSide(color: tokens.borderBright, width: 1.0),
      pressed: true,
    ),
    InteractionPhase.focused => _chronosButtonSurface(
      fill: tokens.surface.withAlpha((255 * 0.5).round()),
      foreground: tokens.foreground,
      borderSide: BorderSide(color: tokens.borderBright, width: 1.5),
    ),
    InteractionPhase.disabled => _chronosButtonSurface(
      fill: const Color(0x00000000),
      foreground: tokens.foregroundMuted.withAlpha(_kDisabledAlpha),
    ),
  };
}

/// Projects a destructive danger Chronos button surface for [phase].
SurfaceProjection projectChronosDangerButton(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  return switch (phase) {
    InteractionPhase.idle => _chronosButtonSurface(
      fill: Color.alphaBlend(
        tokens.accentDanger.withAlpha((255 * 0.14).round()),
        tokens.surface,
      ),
      foreground: tokens.accentDanger,
      borderSide: BorderSide(color: tokens.accentDanger, width: 1.0),
    ),
    InteractionPhase.hovered => _chronosButtonSurface(
      fill: Color.alphaBlend(
        tokens.accentDanger.withAlpha((255 * 0.28).round()),
        tokens.surface,
      ),
      foreground: tokens.foreground,
      borderSide: BorderSide(color: tokens.accentDanger, width: 1.5),
    ),
    InteractionPhase.pressed => _chronosButtonSurface(
      fill: tokens.accentDanger,
      foreground: tokens.background,
      borderSide: BorderSide(color: tokens.foreground, width: 1.5),
      pressed: true,
    ),
    InteractionPhase.focused => _chronosButtonSurface(
      fill: Color.alphaBlend(
        tokens.accentDanger.withAlpha((255 * 0.22).round()),
        tokens.surface,
      ),
      foreground: tokens.accentDanger,
      borderSide: BorderSide(color: tokens.accentDanger, width: 2.0),
    ),
    InteractionPhase.disabled => _chronosButtonSurface(
      fill: tokens.surface.withAlpha(_kDisabledAlpha),
      foreground: tokens.foregroundMuted.withAlpha(_kDisabledAlpha),
      borderSide: BorderSide(
        color: tokens.accentDanger.withAlpha(_kDisabledAlpha),
        width: 1.0,
      ),
    ),
  };
}

/// Projects an active/selected Chronos button surface for [phase].
SurfaceProjection projectChronosSelectedButton(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  return switch (phase) {
    InteractionPhase.idle => _chronosButtonSurface(
      fill: Color.alphaBlend(
        tokens.accent.withAlpha((255 * 0.28).round()),
        tokens.surface,
      ),
      foreground: tokens.foreground,
      borderSide: BorderSide(color: tokens.borderBright, width: 1.5),
    ),
    InteractionPhase.hovered => _chronosButtonSurface(
      fill: Color.alphaBlend(
        tokens.accent.withAlpha((255 * 0.38).round()),
        tokens.surface,
      ),
      foreground: tokens.foreground,
      borderSide: BorderSide(color: tokens.foreground, width: 1.5),
    ),
    InteractionPhase.pressed => _chronosButtonSurface(
      fill: tokens.accent,
      foreground: tokens.background,
      borderSide: BorderSide(color: tokens.borderBright, width: 1.5),
      pressed: true,
    ),
    InteractionPhase.focused => _chronosButtonSurface(
      fill: Color.alphaBlend(
        tokens.accent.withAlpha((255 * 0.32).round()),
        tokens.surface,
      ),
      foreground: tokens.foreground,
      borderSide: BorderSide(color: tokens.borderBright, width: 2.0),
    ),
    InteractionPhase.disabled => _chronosButtonSurface(
      fill: tokens.surface.withAlpha(_kDisabledAlpha),
      foreground: tokens.foregroundMuted.withAlpha(_kDisabledAlpha),
      borderSide: BorderSide(
        color: tokens.borderBright.withAlpha(_kDisabledAlpha),
        width: 1.5,
      ),
    ),
  };
}

/// Projects a default Chronos icon button surface for [phase].
SurfaceProjection projectChronosIconButton(
  ChronosTokens tokens,
  InteractionPhase phase,
) => projectChronosButton(
  tokens,
  phase,
).copyWith(padding: const EdgeInsets.all(10.0));

/// Projects a selected Chronos icon button surface for [phase].
SurfaceProjection projectChronosIconButtonSelected(
  ChronosTokens tokens,
  InteractionPhase phase,
) => projectChronosSelectedButton(
  tokens,
  phase,
).copyWith(padding: const EdgeInsets.all(10.0));

/// Projects a destructive Chronos icon button surface for [phase].
SurfaceProjection projectChronosIconButtonDanger(
  ChronosTokens tokens,
  InteractionPhase phase,
) => projectChronosDangerButton(
  tokens,
  phase,
).copyWith(padding: const EdgeInsets.all(10.0));
