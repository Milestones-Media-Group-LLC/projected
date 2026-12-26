const String kPackProjectorsPartATemplate = r'''
{{FLUTTERWIDGETSIMPORT}}
{{PROJECTEDIMPORT}}

import '{{TOKENSFILENAME}}';

const ProjectedSlot<InteractionPhase> {{BANNERSLOT}} =
    ProjectedSlot<InteractionPhase>(
      '{{PACKNAME}}.banner',
      defaultStates: InteractionPhase.values,
    );

SurfaceProjection project{{CLASSPREFIX}}ButtonPrimary(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  final Color bg = switch (phase) {
    InteractionPhase.disabled => tokens.surfaceAlt,
    InteractionPhase.pressed => Color.lerp(tokens.primary, tokens.background, 0.2)!,
    InteractionPhase.hovered || InteractionPhase.focused => Color.lerp(
      tokens.primary,
      tokens.foreground,
      0.12,
    )!,
    InteractionPhase.idle => tokens.primary,
  };
  final Color fg = phase == InteractionPhase.disabled
      ? tokens.mutedForeground
      : tokens.onPrimary;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius),
    ),
    contentColor: fg,
    textStyle: TextStyle(color: fg, fontSize: 14, fontWeight: FontWeight.w600),
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
    scale: phase == InteractionPhase.pressed ? 0.97 : 1.0,
  );
}

SurfaceProjection project{{CLASSPREFIX}}ButtonSecondary(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  final Color bg = phase == InteractionPhase.disabled
      ? tokens.surface
      : (phase == InteractionPhase.hovered
            ? Color.lerp(tokens.surfaceAlt, tokens.primary, 0.15)!
            : tokens.surfaceAlt);
  final Color fg = phase == InteractionPhase.disabled
      ? tokens.mutedForeground
      : tokens.foreground;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.border, width: tokens.borderWidth),
    ),
    contentColor: fg,
    textStyle: TextStyle(color: fg, fontSize: 14, fontWeight: FontWeight.w600),
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
    scale: phase == InteractionPhase.pressed ? 0.97 : 1.0,
  );
}

SurfaceProjection project{{CLASSPREFIX}}ButtonOutlined(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  final Color borderColor = phase == InteractionPhase.focused
      ? tokens.primary
      : tokens.border;
  final Color fg = phase == InteractionPhase.disabled
      ? tokens.mutedForeground
      : tokens.primary;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.hovered
          ? tokens.primary.withAlpha(20)
          : const Color(0x00000000),
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: borderColor, width: tokens.borderWidth),
    ),
    contentColor: fg,
    textStyle: TextStyle(color: fg, fontSize: 14, fontWeight: FontWeight.w600),
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
  );
}

SurfaceProjection project{{CLASSPREFIX}}ButtonGhost(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  final Color fg = phase == InteractionPhase.disabled
      ? tokens.mutedForeground
      : tokens.foreground;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.hovered
          ? tokens.surfaceAlt
          : const Color(0x00000000),
      borderRadius: BorderRadius.circular(tokens.radius),
    ),
    contentColor: fg,
    textStyle: TextStyle(color: fg, fontSize: 14, fontWeight: FontWeight.w500),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
  );
}

SurfaceProjection project{{CLASSPREFIX}}ButtonDanger(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  final Color bg = phase == InteractionPhase.disabled
      ? tokens.surfaceAlt
      : tokens.danger;
  final Color fg = phase == InteractionPhase.disabled
      ? tokens.mutedForeground
      : tokens.onDanger;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius),
    ),
    contentColor: fg,
    textStyle: TextStyle(color: fg, fontSize: 14, fontWeight: FontWeight.w600),
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
    scale: phase == InteractionPhase.pressed ? 0.97 : 1.0,
  );
}

SurfaceProjection project{{CLASSPREFIX}}ButtonSelected(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.accent,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.foreground, width: tokens.borderWidth),
    ),
    contentColor: tokens.onPrimary,
    textStyle: TextStyle(
      color: tokens.onPrimary,
      fontSize: 14,
      fontWeight: FontWeight.w700,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
  );
}

SurfaceProjection project{{CLASSPREFIX}}IconButton(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  final Color fg = phase == InteractionPhase.disabled
      ? tokens.mutedForeground
      : tokens.foreground;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.hovered
          ? tokens.surfaceAlt
          : tokens.surface,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.border, width: tokens.borderWidth),
    ),
    contentColor: fg,
    padding: const EdgeInsets.all(8),
  );
}

SurfaceProjection project{{CLASSPREFIX}}IconButtonSelected(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.primary,
      borderRadius: BorderRadius.circular(tokens.radius),
    ),
    contentColor: tokens.onPrimary,
    padding: const EdgeInsets.all(8),
  );
}

SurfaceProjection project{{CLASSPREFIX}}IconButtonDanger(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.danger.withAlpha(32),
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.danger, width: tokens.borderWidth),
    ),
    contentColor: tokens.danger,
    padding: const EdgeInsets.all(8),
  );
}

SurfaceProjection project{{CLASSPREFIX}}Panel(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surface,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.border, width: tokens.borderWidth),
    ),
    contentColor: tokens.foreground,
    textStyle: TextStyle(color: tokens.foreground, fontSize: 14),
    padding: const EdgeInsets.all(16),
  );
}

SurfaceProjection project{{CLASSPREFIX}}Card(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surfaceAlt,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.border, width: tokens.borderWidth),
    ),
    contentColor: tokens.foreground,
    textStyle: TextStyle(color: tokens.foreground, fontSize: 14),
    padding: const EdgeInsets.all(16),
  );
}

SurfaceProjection project{{CLASSPREFIX}}Badge(
  {{TOKENSCLASS}} tokens,
  ProjectedTone tone,
) {
  final Color color = switch (tone) {
    ProjectedTone.neutral => tokens.mutedForeground,
    ProjectedTone.accent || ProjectedTone.info => tokens.primary,
    ProjectedTone.success => tokens.accent,
    ProjectedTone.warning => tokens.primary,
    ProjectedTone.danger => tokens.danger,
  };
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: color.withAlpha(32),
      borderRadius: BorderRadius.circular(tokens.radius / 2),
      border: Border.all(color: color),
    ),
    contentColor: color,
    textStyle: TextStyle(
      color: color,
      fontSize: 11,
      fontWeight: FontWeight.w700,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
  );
}

''';
