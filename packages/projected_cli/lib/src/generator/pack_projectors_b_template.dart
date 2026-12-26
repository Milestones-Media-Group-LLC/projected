const String kPackProjectorsPartBTemplate = r'''
SurfaceProjection project{{CLASSPREFIX}}SwitchTrackSelected(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled ? tokens.surfaceAlt : tokens.primary,
      borderRadius: BorderRadius.circular(999),
    ),
  );
}

SurfaceProjection project{{CLASSPREFIX}}SwitchTrackUnselected(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surfaceAlt,
      borderRadius: BorderRadius.circular(999),
      border: Border.all(color: tokens.border, width: tokens.borderWidth),
    ),
  );
}

SurfaceProjection project{{CLASSPREFIX}}SwitchThumb(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.foreground,
      shape: BoxShape.circle,
    ),
  );
}

SurfaceProjection project{{CLASSPREFIX}}CheckboxSelected(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.primary,
      borderRadius: BorderRadius.circular(4),
    ),
    contentColor: tokens.onPrimary,
  );
}

SurfaceProjection project{{CLASSPREFIX}}CheckboxUnselected(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surface,
      borderRadius: BorderRadius.circular(4),
      border: Border.all(color: tokens.border, width: tokens.borderWidth),
    ),
    contentColor: tokens.foreground,
  );
}

SurfaceProjection project{{CLASSPREFIX}}RadioSelected(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surface,
      shape: BoxShape.circle,
      border: Border.all(color: tokens.primary, width: 2),
    ),
    contentColor: tokens.primary,
  );
}

SurfaceProjection project{{CLASSPREFIX}}RadioUnselected(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surface,
      shape: BoxShape.circle,
      border: Border.all(color: tokens.border, width: tokens.borderWidth),
    ),
    contentColor: tokens.mutedForeground,
  );
}

SurfaceProjection project{{CLASSPREFIX}}SegmentTrack(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surface,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.border, width: tokens.borderWidth),
    ),
    padding: const EdgeInsets.all(4),
    duration: Duration.zero,
  );
}

SurfaceProjection project{{CLASSPREFIX}}SegmentSelected(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.primary,
      borderRadius: BorderRadius.circular(tokens.radius * 0.75),
    ),
    contentColor: tokens.onPrimary,
    textStyle: TextStyle(
      color: tokens.onPrimary,
      fontSize: 13,
      fontWeight: FontWeight.w600,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
  );
}

SurfaceProjection project{{CLASSPREFIX}}SegmentUnselected(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.hovered
          ? tokens.surfaceAlt
          : const Color(0x00000000),
      borderRadius: BorderRadius.circular(tokens.radius * 0.75),
    ),
    contentColor: tokens.foreground,
    textStyle: TextStyle(
      color: tokens.foreground,
      fontSize: 13,
      fontWeight: FontWeight.w500,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
  );
}

SurfaceProjection project{{CLASSPREFIX}}SliderActiveTrack(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.primary,
      borderRadius: BorderRadius.circular(999),
    ),
  );
}

SurfaceProjection project{{CLASSPREFIX}}SliderInactiveTrack(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surfaceAlt,
      borderRadius: BorderRadius.circular(999),
    ),
  );
}

SurfaceProjection project{{CLASSPREFIX}}SliderThumb(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.foreground,
      shape: BoxShape.circle,
      border: Border.all(color: tokens.primary, width: 2),
    ),
    scale: phase == InteractionPhase.pressed ? 1.15 : 1.0,
  );
}

SurfaceProjection project{{CLASSPREFIX}}TextField(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surface,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(
        color: phase == InteractionPhase.focused ? tokens.primary : tokens.border,
        width: tokens.borderWidth,
      ),
    ),
    contentColor: tokens.foreground,
    textStyle: TextStyle(color: tokens.foreground, fontSize: 14),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
  );
}

SurfaceProjection project{{CLASSPREFIX}}Banner(
  {{TOKENSCLASS}} tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.accent.withAlpha(36),
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.accent, width: tokens.borderWidth),
    ),
    contentColor: tokens.foreground,
    textStyle: TextStyle(
      color: tokens.foreground,
      fontSize: 13,
      fontWeight: FontWeight.w600,
    ),
    padding: const EdgeInsets.all(14),
  );
}
''';
