import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../projectors/m3_button_projectors.dart';
import '../projectors/m3_checkbox_projectors.dart';
import '../projectors/m3_radio_projectors.dart';
import '../projectors/m3_slider_projectors.dart';
import '../projectors/m3_switch_projectors.dart';
import '../projectors/m3_text_field_projectors.dart';
import '../tokens/m3_color_scheme.dart';
import '../tokens/m3_elevation.dart';

/// Creates a typed [ProjectedThemePack] pre-populated with Material 3 slots and
/// part builders derived from [tokens].
///
/// Customize [id], [displayName], [motion], [platformAdapter], [extensions],
/// or [fallback] to integrate with an application theme hierarchy.
TypedProjectedThemePack<M3ColorScheme> m3ThemePack(
  M3ColorScheme tokens, {
  String id = 'projected.m3',
  String displayName = 'Material 3',
  ProjectedMotionPolicy motion = const ProjectedMotionPolicy(),
  PlatformProjectionAdapter? platformAdapter =
      ProjectedPlatformAdapters.standard,
  Iterable<ProjectedPackExtension> extensions =
      const <ProjectedPackExtension>[],
  ProjectedThemePack? fallback,
}) {
  return ProjectedThemePack.define<M3ColorScheme>(
    id: id,
    tokens: tokens,
    registerSlots: _registerM3Slots,
    registerParts: _registerM3Parts,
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

void _registerM3Slots(ProjectedSlotRegistry<M3ColorScheme> slots) {
  slots
    ..register<InteractionPhase>(ProjectedSlots.buttonPrimary, projectM3Filled)
    ..register<InteractionPhase>(ProjectedSlots.buttonSecondary, projectM3Tonal)
    ..register<InteractionPhase>(
      ProjectedSlots.buttonOutlined,
      projectM3Outlined,
    )
    ..register<InteractionPhase>(ProjectedSlots.buttonGhost, projectM3Text)
    ..register<InteractionPhase>(
      ProjectedSlots.buttonDanger,
      _projectM3DangerButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonSelected,
      _projectM3SelectedButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButton,
      _projectM3IconButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButtonSelected,
      _projectM3IconButtonSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButtonDanger,
      _projectM3IconButtonDanger,
    )
    ..register<InteractionPhase>(ProjectedSlots.surface, _projectM3Surface)
    ..register<InteractionPhase>(ProjectedSlots.panel, _projectM3Surface)
    ..register<InteractionPhase>(ProjectedSlots.card, _projectM3Card)
    ..register<ProjectedTone>(ProjectedSlots.badge, _projectM3Badge)
    ..register<InteractionPhase>(
      ProjectedSlots.switchTrackSelected,
      projectM3SwitchTrackSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchTrackUnselected,
      projectM3SwitchTrackUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchThumbSelected,
      projectM3SwitchThumbSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchThumbUnselected,
      projectM3SwitchThumbUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.checkboxSelected,
      projectM3CheckboxSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.checkboxUnselected,
      projectM3CheckboxUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.radioSelected,
      projectM3RadioSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.radioUnselected,
      projectM3RadioUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentTrack,
      _projectM3SegmentTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentSelected,
      _projectM3SegmentSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentUnselected,
      _projectM3SegmentUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderActiveTrack,
      projectM3SliderActiveTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderInactiveTrack,
      projectM3SliderInactiveTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderThumb,
      projectM3SliderThumb,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.textField,
      projectM3OutlinedTextField,
    );
}

void _registerM3Parts(ProjectedPartRegistry<M3ColorScheme> parts) {
  parts.register<ProjectedSwitchLayoutData>(
    ProjectedParts.switchLayout,
    _buildM3SwitchLayout,
  );
}

const Color _m3ErrorColor = Color(0xFFBA1A1A);
const Color _m3OnErrorColor = Color(0xFFFFFFFF);
const Color _m3SuccessColor = Color(0xFF146C2E);
const Color _m3WarningColor = Color(0xFF9A5B00);

SurfaceProjection _projectM3DangerButton(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final Color baseBg = switch (phase) {
    InteractionPhase.disabled => colors.onSurface.withAlpha(
      (255 * 0.12).round(),
    ),
    InteractionPhase.pressed => Color.lerp(
      _m3ErrorColor,
      colors.onSurface,
      0.12,
    )!,
    InteractionPhase.hovered || InteractionPhase.focused => Color.lerp(
      _m3ErrorColor,
      _m3OnErrorColor,
      0.08,
    )!,
    InteractionPhase.idle => _m3ErrorColor,
  };
  final Color fg = phase == InteractionPhase.disabled
      ? colors.onSurface.withAlpha((255 * 0.38).round())
      : _m3OnErrorColor;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: baseBg,
      borderRadius: BorderRadius.circular(20.0),
    ),
    contentColor: fg,
    textStyle: TextStyle(color: fg, fontWeight: FontWeight.w500, fontSize: 14),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    scale: phase == InteractionPhase.pressed ? 0.98 : 1.0,
    duration: const Duration(milliseconds: 140),
  );
}

SurfaceProjection _projectM3SelectedButton(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  return projectM3Tonal(colors, phase).copyWith(
    decoration: BoxDecoration(
      color: colors.primaryContainer,
      borderRadius: BorderRadius.circular(20.0),
      border: Border.all(color: colors.primary, width: 1.5),
    ),
    contentColor: colors.onPrimaryContainer,
    textStyle: TextStyle(
      color: colors.onPrimaryContainer,
      fontWeight: FontWeight.w600,
      fontSize: 14,
    ),
  );
}

SurfaceProjection _projectM3IconButton(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final Color bg = switch (phase) {
    InteractionPhase.hovered => colors.onSurfaceVariant.withAlpha(20),
    InteractionPhase.focused => colors.onSurfaceVariant.withAlpha(30),
    InteractionPhase.pressed => colors.onSurfaceVariant.withAlpha(38),
    InteractionPhase.idle ||
    InteractionPhase.disabled => const Color(0x00000000),
  };
  final Color fg = phase == InteractionPhase.disabled
      ? colors.onSurface.withAlpha(97)
      : colors.onSurfaceVariant;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(20.0),
    ),
    contentColor: fg,
    padding: const EdgeInsets.all(8.0),
    scale: phase == InteractionPhase.pressed ? 0.95 : 1.0,
  );
}

SurfaceProjection _projectM3IconButtonSelected(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: colors.primary,
      borderRadius: BorderRadius.circular(20.0),
    ),
    contentColor: colors.onPrimary,
    padding: const EdgeInsets.all(8.0),
    scale: phase == InteractionPhase.pressed ? 0.95 : 1.0,
  );
}

SurfaceProjection _projectM3IconButtonDanger(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: _m3ErrorColor.withAlpha(phase == InteractionPhase.idle ? 24 : 44),
      borderRadius: BorderRadius.circular(20.0),
    ),
    contentColor: _m3ErrorColor,
    padding: const EdgeInsets.all(8.0),
    scale: phase == InteractionPhase.pressed ? 0.95 : 1.0,
  );
}

SurfaceProjection _projectM3Surface(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: colors.surface,
      borderRadius: BorderRadius.circular(16.0),
      border: Border.all(color: colors.outline.withAlpha(64)),
    ),
    contentColor: colors.onSurface,
    textStyle: TextStyle(
      color: colors.onSurface,
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
    padding: const EdgeInsets.all(16.0),
  );
}

SurfaceProjection _projectM3Card(M3ColorScheme colors, InteractionPhase phase) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: colors.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(16.0),
      boxShadow: toBoxShadows(1, colors.onSurface),
    ),
    contentColor: colors.onSurface,
    textStyle: TextStyle(
      color: colors.onSurface,
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
    padding: const EdgeInsets.all(16.0),
  );
}

SurfaceProjection _projectM3Badge(M3ColorScheme colors, ProjectedTone tone) {
  final (Color bg, Color fg) = switch (tone) {
    ProjectedTone.neutral => (
      colors.surfaceContainerHighest,
      colors.onSurfaceVariant,
    ),
    ProjectedTone.accent => (
      colors.primaryContainer,
      colors.onPrimaryContainer,
    ),
    ProjectedTone.info => (
      colors.secondaryContainer,
      colors.onSecondaryContainer,
    ),
    ProjectedTone.success => (_m3SuccessColor.withAlpha(32), _m3SuccessColor),
    ProjectedTone.warning => (_m3WarningColor.withAlpha(32), _m3WarningColor),
    ProjectedTone.danger => (_m3ErrorColor.withAlpha(32), _m3ErrorColor),
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(999.0),
    ),
    contentColor: fg,
    textStyle: TextStyle(color: fg, fontSize: 11, fontWeight: FontWeight.w600),
    padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
  );
}

SurfaceProjection _projectM3SegmentTrack(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: colors.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(999.0),
      border: Border.all(color: colors.outline.withAlpha(90)),
    ),
    padding: const EdgeInsets.all(4.0),
    duration: Duration.zero,
  );
}

SurfaceProjection _projectM3SegmentSelected(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: colors.secondaryContainer,
      borderRadius: BorderRadius.circular(999.0),
    ),
    contentColor: colors.onSecondaryContainer,
    textStyle: TextStyle(
      color: colors.onSecondaryContainer,
      fontSize: 13,
      fontWeight: FontWeight.w600,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
  );
}

SurfaceProjection _projectM3SegmentUnselected(
  M3ColorScheme colors,
  InteractionPhase phase,
) {
  final Color bg = phase == InteractionPhase.hovered
      ? colors.onSurface.withAlpha(16)
      : const Color(0x00000000);
  final Color fg = phase == InteractionPhase.disabled
      ? colors.onSurface.withAlpha(97)
      : colors.onSurfaceVariant;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(999.0),
    ),
    contentColor: fg,
    textStyle: TextStyle(color: fg, fontSize: 13, fontWeight: FontWeight.w500),
    padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
  );
}

Widget _buildM3SwitchLayout(
  BuildContext context,
  M3ColorScheme tokens,
  ProjectedSwitchLayoutData data,
) {
  return ProjectedSurface(
    projection: data.trackProjection,
    child: SizedBox(
      width: 52,
      height: 32,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          AnimatedPositioned(
            duration: data.duration,
            curve: data.curve,
            left: data.selected ? 24 : 4,
            width: data.selected ? 24 : 16,
            height: data.selected ? 24 : 16,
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
