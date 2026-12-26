import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../projectors/cupertino_checkbox_projectors.dart';
import '../projectors/cupertino_projectors.dart';
import '../projectors/cupertino_radio_projectors.dart';
import '../projectors/cupertino_slider_projectors.dart';
import '../projectors/cupertino_switch_projectors.dart';
import '../projectors/cupertino_text_field_projectors.dart';
import '../tokens/cupertino_tokens.dart';

TypedProjectedThemePack<CupertinoTokens> cupertinoThemePack(
  CupertinoTokens tokens, {
  String id = 'projected.cupertino',
  String displayName = 'Cupertino',
  ProjectedMotionPolicy motion = const ProjectedMotionPolicy(
    duration: Duration(milliseconds: 180),
    curve: Curves.easeOutCubic,
  ),
  PlatformProjectionAdapter? platformAdapter =
      ProjectedPlatformAdapters.standard,
  Iterable<ProjectedPackExtension> extensions =
      const <ProjectedPackExtension>[],
  ProjectedThemePack? fallback,
}) {
  return ProjectedThemePack.define<CupertinoTokens>(
    id: id,
    tokens: tokens,
    registerSlots: _registerCupertinoSlots,
    registerParts: _registerCupertinoParts,
    options: ProjectedPackOptions(
      displayName: displayName,
      motion: motion,
      platformAdapter: platformAdapter,
      clearPlatformAdapter: platformAdapter == null,
      extensions: extensions,
      fallback: fallback,
    ),
  );
}

void _registerCupertinoSlots(ProjectedSlotRegistry<CupertinoTokens> slots) {
  slots
    ..register<InteractionPhase>(
      ProjectedSlots.buttonPrimary,
      projectCupertinoButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonSecondary,
      _projectCupertinoTintedButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonOutlined,
      _projectCupertinoOutlinedButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonGhost,
      _projectCupertinoGhostButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonDanger,
      _projectCupertinoDangerButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonSelected,
      _projectCupertinoSelectedButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButton,
      _projectCupertinoIconButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButtonSelected,
      _projectCupertinoIconButtonSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButtonDanger,
      _projectCupertinoIconButtonDanger,
    )
    ..register<InteractionPhase>(ProjectedSlots.surface, _projectCupertinoPanel)
    ..register<InteractionPhase>(ProjectedSlots.panel, _projectCupertinoPanel)
    ..register<InteractionPhase>(ProjectedSlots.card, projectCupertinoGlass)
    ..register<ProjectedTone>(ProjectedSlots.badge, _projectCupertinoBadge)
    ..register<InteractionPhase>(
      ProjectedSlots.switchTrackSelected,
      projectCupertinoSwitchTrackSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchTrackUnselected,
      projectCupertinoSwitchTrackUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchThumbSelected,
      projectCupertinoSwitchThumb,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchThumbUnselected,
      projectCupertinoSwitchThumb,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.checkboxSelected,
      projectCupertinoCheckboxSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.checkboxUnselected,
      projectCupertinoCheckboxUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.radioSelected,
      projectCupertinoRadioSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.radioUnselected,
      projectCupertinoRadioUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentTrack,
      _projectCupertinoSegmentTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentSelected,
      _projectCupertinoSegmentSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentUnselected,
      _projectCupertinoSegmentUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderActiveTrack,
      projectCupertinoSliderActiveTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderInactiveTrack,
      projectCupertinoSliderInactiveTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderThumb,
      projectCupertinoSliderThumb,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.textField,
      projectCupertinoTextField,
    );
}

void _registerCupertinoParts(ProjectedPartRegistry<CupertinoTokens> parts) {
  parts.register<ProjectedSwitchLayoutData>(
    ProjectedParts.switchLayout,
    _buildCupertinoSwitchLayout,
  );
}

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
