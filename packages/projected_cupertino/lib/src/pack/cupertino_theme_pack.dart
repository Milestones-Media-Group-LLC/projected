import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../projectors/cupertino_checkbox_projectors.dart';
import '../projectors/cupertino_projectors.dart';
import '../projectors/cupertino_radio_projectors.dart';
import '../projectors/cupertino_slider_projectors.dart';
import '../projectors/cupertino_switch_projectors.dart';
import '../projectors/cupertino_text_field_projectors.dart';
import '../tokens/cupertino_tokens.dart';

part 'cupertino_theme_pack_projectors.dart';

/// Creates a typed [ProjectedThemePack] pre-populated with Cupertino slots and
/// part builders derived from [tokens].
///
/// Customize [id], [displayName], [motion], [platformAdapter], [extensions],
/// or [fallback] to integrate with an application theme hierarchy.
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
  _registerCupertinoButtonSlots(slots);
  _registerCupertinoControlSlots(slots);
}

void _registerCupertinoButtonSlots(
  ProjectedSlotRegistry<CupertinoTokens> slots,
) {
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
    ..register<ProjectedTone>(ProjectedSlots.badge, _projectCupertinoBadge);
}

void _registerCupertinoControlSlots(
  ProjectedSlotRegistry<CupertinoTokens> slots,
) {
  slots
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
