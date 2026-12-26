part of 'cupertino_theme_pack.dart';

const Color _cupertinoDanger = Color(0xFFFF3B30);
const Color _cupertinoSuccess = Color(0xFF34C759);
const Color _cupertinoWarning = Color(0xFFFF9500);
const Color _cupertinoInfo = Color(0xFF0A84FF);
const Color _cupertinoOnFilled = Color(0xFFFFFFFF);

SurfaceProjection _projectCupertinoTintedButton(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final Color fg = phase == InteractionPhase.disabled
      ? tokens.onBackground.withAlpha(90)
      : tokens.primary;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.primary.withAlpha(
        phase == InteractionPhase.pressed ? 56 : 34,
      ),
      borderRadius: BorderRadius.circular(10.0),
    ),
    contentColor: fg,
    textStyle: TextStyle(color: fg, fontSize: 15, fontWeight: FontWeight.w600),
    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
    scale: phase == InteractionPhase.pressed ? 0.97 : 1.0,
  );
}

SurfaceProjection _projectCupertinoOutlinedButton(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final Color fg = phase == InteractionPhase.disabled
      ? tokens.onBackground.withAlpha(90)
      : tokens.primary;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.hovered
          ? tokens.primary.withAlpha(18)
          : const Color(0x00000000),
      borderRadius: BorderRadius.circular(10.0),
      border: Border.all(color: fg.withAlpha(160)),
    ),
    contentColor: fg,
    textStyle: TextStyle(color: fg, fontSize: 15, fontWeight: FontWeight.w500),
    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
    scale: phase == InteractionPhase.pressed ? 0.97 : 1.0,
  );
}

SurfaceProjection _projectCupertinoGhostButton(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final Color fg = phase == InteractionPhase.disabled
      ? tokens.onBackground.withAlpha(90)
      : tokens.primary;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.hovered
          ? tokens.primary.withAlpha(20)
          : const Color(0x00000000),
      borderRadius: BorderRadius.circular(10.0),
    ),
    contentColor: fg,
    textStyle: TextStyle(color: fg, fontSize: 15, fontWeight: FontWeight.w500),
    padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 9.0),
    scale: phase == InteractionPhase.pressed ? 0.97 : 1.0,
  );
}

SurfaceProjection _projectCupertinoDangerButton(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final Color bg = phase == InteractionPhase.disabled
      ? tokens.onBackground.withAlpha(32)
      : _cupertinoDanger;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(10.0),
    ),
    contentColor: _cupertinoOnFilled,
    textStyle: const TextStyle(
      color: _cupertinoOnFilled,
      fontSize: 15,
      fontWeight: FontWeight.w600,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
    scale: phase == InteractionPhase.pressed ? 0.97 : 1.0,
  );
}

SurfaceProjection _projectCupertinoSelectedButton(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.primary,
      borderRadius: BorderRadius.circular(10.0),
      border: Border.all(color: tokens.onPrimary.withAlpha(120), width: 1.5),
    ),
    contentColor: tokens.onPrimary,
    textStyle: TextStyle(
      color: tokens.onPrimary,
      fontSize: 15,
      fontWeight: FontWeight.w600,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
    scale: phase == InteractionPhase.pressed ? 0.97 : 1.0,
  );
}

SurfaceProjection _projectCupertinoIconButton(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final Color fg = phase == InteractionPhase.disabled
      ? tokens.onBackground.withAlpha(90)
      : tokens.primary;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.primary.withAlpha(
        phase == InteractionPhase.hovered ? 36 : 22,
      ),
      borderRadius: BorderRadius.circular(10.0),
    ),
    contentColor: fg,
    padding: const EdgeInsets.all(8.0),
    scale: phase == InteractionPhase.pressed ? 0.94 : 1.0,
  );
}

SurfaceProjection _projectCupertinoIconButtonSelected(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.primary,
      borderRadius: BorderRadius.circular(10.0),
    ),
    contentColor: tokens.onPrimary,
    padding: const EdgeInsets.all(8.0),
    scale: phase == InteractionPhase.pressed ? 0.94 : 1.0,
  );
}

SurfaceProjection _projectCupertinoIconButtonDanger(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: _cupertinoDanger.withAlpha(26),
      borderRadius: BorderRadius.circular(10.0),
    ),
    contentColor: _cupertinoDanger,
    padding: const EdgeInsets.all(8.0),
    scale: phase == InteractionPhase.pressed ? 0.94 : 1.0,
  );
}

SurfaceProjection _projectCupertinoPanel(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.background,
      borderRadius: BorderRadius.circular(14.0),
      border: Border.all(color: tokens.onBackground.withAlpha(28)),
    ),
    contentColor: tokens.onBackground,
    textStyle: TextStyle(
      color: tokens.onBackground,
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
    padding: const EdgeInsets.all(14.0),
  );
}

SurfaceProjection _projectCupertinoBadge(
  CupertinoTokens tokens,
  ProjectedTone tone,
) {
  final Color color = switch (tone) {
    ProjectedTone.neutral => tokens.onBackground.withAlpha(180),
    ProjectedTone.accent => tokens.primary,
    ProjectedTone.info => _cupertinoInfo,
    ProjectedTone.success => _cupertinoSuccess,
    ProjectedTone.warning => _cupertinoWarning,
    ProjectedTone.danger => _cupertinoDanger,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: color.withAlpha(32),
      borderRadius: BorderRadius.circular(8.0),
    ),
    contentColor: color,
    textStyle: TextStyle(
      color: color,
      fontSize: 11,
      fontWeight: FontWeight.w600,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
  );
}

SurfaceProjection _projectCupertinoSegmentTrack(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.onBackground.withAlpha(18),
      borderRadius: BorderRadius.circular(9.0),
    ),
    padding: const EdgeInsets.all(3.0),
    duration: Duration.zero,
  );
}

SurfaceProjection _projectCupertinoSegmentSelected(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.background,
      borderRadius: BorderRadius.circular(7.0),
      boxShadow: <BoxShadow>[
        BoxShadow(
          color: tokens.onBackground.withAlpha(24),
          blurRadius: 4,
          offset: const Offset(0, 1),
        ),
      ],
    ),
    contentColor: tokens.onBackground,
    textStyle: TextStyle(
      color: tokens.onBackground,
      fontSize: 13,
      fontWeight: FontWeight.w600,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 7.0),
  );
}

SurfaceProjection _projectCupertinoSegmentUnselected(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final Color fg = phase == InteractionPhase.disabled
      ? tokens.onBackground.withAlpha(90)
      : tokens.onBackground.withAlpha(190);
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: const Color(0x00000000),
      borderRadius: BorderRadius.circular(7.0),
    ),
    contentColor: fg,
    textStyle: TextStyle(color: fg, fontSize: 13, fontWeight: FontWeight.w500),
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 7.0),
  );
}

Widget _buildCupertinoSwitchLayout(
  BuildContext context,
  CupertinoTokens tokens,
  ProjectedSwitchLayoutData data,
) {
  return ProjectedSurface(
    projection: data.trackProjection,
    child: SizedBox(
      width: 51,
      height: 31,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          AnimatedPositioned(
            duration: data.duration,
            curve: data.curve,
            left: data.selected ? 22 : 2,
            width: 27,
            height: 27,
            child: ProjectedSurface(
              projection: data.thumbProjection,
              child: const SizedBox.expand(),
            ),
          ),
        ],
      ),
    ),
  );
}
