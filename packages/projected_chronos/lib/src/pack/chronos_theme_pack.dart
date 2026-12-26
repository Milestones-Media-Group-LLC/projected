import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../projectors/chronos_badge_projector.dart';
import '../projectors/chronos_button_projector.dart';
import '../projectors/chronos_checkbox_projectors.dart';
import '../projectors/chronos_panel_projector.dart';
import '../projectors/chronos_radio_projectors.dart';
import '../projectors/chronos_segmented_projectors.dart';
import '../projectors/chronos_slider_projectors.dart';
import '../projectors/chronos_switch_projectors.dart';
import '../projectors/chronos_text_field_projectors.dart';
import '../tokens/chronos_tokens.dart';

/// Builds a [TypedProjectedThemePack] for [ChronosTokens] covering all standard slots and parts.
TypedProjectedThemePack<ChronosTokens> chronosThemePack({
  ChronosTokens tokens = ChronosTokens.lcars,
  String? id,
  String? displayName,
  ProjectedMotionPolicy motion = const ProjectedMotionPolicy(
    duration: Duration(milliseconds: 150),
    curve: Curves.easeOutCubic,
  ),
  PlatformProjectionAdapter? platformAdapter =
      ProjectedPlatformAdapters.standard,
  Iterable<ProjectedPackExtension> extensions =
      const <ProjectedPackExtension>[],
  ProjectedThemePack? fallback,
}) {
  return ProjectedThemePack.define<ChronosTokens>(
    id: id ?? 'projected.chronos',
    tokens: tokens,
    registerSlots: _registerChronosSlots,
    registerParts: _registerChronosParts,
    options: ProjectedPackOptions(
      displayName: displayName ?? tokens.name,
      motion: motion,
      platformAdapter: platformAdapter,
      clearPlatformAdapter: platformAdapter == null,
      extensions: extensions,
      fallback: fallback,
    ),
  );
}

/// Builds a [TypedProjectedThemePack] preconfigured from a named [ChronosTheme] preset.
TypedProjectedThemePack<ChronosTokens> chronosThemePackPreset(
  ChronosTheme preset, {
  String? id,
  String? displayName,
  ProjectedMotionPolicy motion = const ProjectedMotionPolicy(
    duration: Duration(milliseconds: 150),
    curve: Curves.easeOutCubic,
  ),
  PlatformProjectionAdapter? platformAdapter =
      ProjectedPlatformAdapters.standard,
  Iterable<ProjectedPackExtension> extensions =
      const <ProjectedPackExtension>[],
  ProjectedThemePack? fallback,
}) {
  final ChronosTokens tokens = preset.tokens;
  return chronosThemePack(
    tokens: tokens,
    id: id ?? 'projected.chronos.${preset.name}',
    displayName: displayName ?? tokens.name,
    motion: motion,
    platformAdapter: platformAdapter,
    extensions: extensions,
    fallback: fallback,
  );
}

void _registerChronosSlots(ProjectedSlotRegistry<ChronosTokens> slots) {
  slots
    ..register<InteractionPhase>(
      ProjectedSlots.buttonPrimary,
      projectChronosFilledButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonSecondary,
      projectChronosGhostButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonOutlined,
      projectChronosButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonGhost,
      projectChronosGhostButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonDanger,
      projectChronosDangerButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonSelected,
      projectChronosSelectedButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButton,
      projectChronosIconButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButtonSelected,
      projectChronosIconButtonSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButtonDanger,
      projectChronosIconButtonDanger,
    )
    ..register<InteractionPhase>(ProjectedSlots.surface, projectChronosPanel)
    ..register<InteractionPhase>(ProjectedSlots.panel, projectChronosPanel)
    ..register<InteractionPhase>(ProjectedSlots.card, projectChronosCard)
    ..register<ProjectedTone>(ProjectedSlots.badge, _projectChronosBadgeTone)
    ..register<InteractionPhase>(
      ProjectedSlots.switchTrackSelected,
      projectChronosSwitchTrackSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchTrackUnselected,
      projectChronosSwitchTrackUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchThumbSelected,
      projectChronosSwitchThumbSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchThumbUnselected,
      projectChronosSwitchThumbUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.checkboxSelected,
      projectChronosCheckboxSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.checkboxUnselected,
      projectChronosCheckboxUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.radioSelected,
      projectChronosRadioSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.radioUnselected,
      projectChronosRadioUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentTrack,
      _projectChronosSegmentTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentSelected,
      projectChronosSegmentSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentUnselected,
      projectChronosSegmentUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderActiveTrack,
      projectChronosSliderActiveTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderInactiveTrack,
      projectChronosSliderInactiveTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderThumb,
      projectChronosSliderThumb,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.textField,
      projectChronosTextField,
    );
}

void _registerChronosParts(ProjectedPartRegistry<ChronosTokens> parts) {
  parts
    ..register<ProjectedSwitchLayoutData>(
      ProjectedParts.switchLayout,
      _buildChronosSwitchLayout,
    )
    ..register<ProjectedCheckboxIndicatorData>(
      ProjectedParts.checkboxIndicator,
      _buildChronosCheckboxIndicator,
    )
    ..register<ProjectedRadioIndicatorData>(
      ProjectedParts.radioIndicator,
      _buildChronosRadioIndicator,
    )
    ..register<ProjectedPanelFrameData>(
      ProjectedParts.panelFrame,
      _buildChronosPanelFrame,
    );
}

SurfaceProjection _projectChronosBadgeTone(
  ChronosTokens tokens,
  ProjectedTone tone,
) {
  final ChronosBadgeTone chronosTone = switch (tone) {
    ProjectedTone.neutral => ChronosBadgeTone.neutral,
    ProjectedTone.accent => ChronosBadgeTone.accent,
    ProjectedTone.info => ChronosBadgeTone.info,
    ProjectedTone.success => ChronosBadgeTone.success,
    ProjectedTone.warning => ChronosBadgeTone.warning,
    ProjectedTone.danger => ChronosBadgeTone.danger,
  };
  return projectChronosBadge(tokens, chronosTone);
}

SurfaceProjection _projectChronosSegmentTrack(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surface,
      borderRadius: BorderRadius.circular(4.0),
      border: Border.all(color: tokens.borderMuted),
    ),
    padding: const EdgeInsets.all(3.0),
    duration: Duration.zero,
  );
}

Widget _buildChronosSwitchLayout(
  BuildContext context,
  ChronosTokens tokens,
  ProjectedSwitchLayoutData data,
) {
  return ProjectedSurface(
    projection: data.trackProjection,
    child: SizedBox(
      width: 48,
      height: 24,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          AnimatedPositioned(
            duration: data.duration,
            curve: data.curve,
            left: data.selected ? 26 : 4,
            width: 18,
            height: 16,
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

Widget _buildChronosCheckboxIndicator(
  BuildContext context,
  ChronosTokens tokens,
  ProjectedCheckboxIndicatorData data,
) {
  if (!data.selected) {
    return const SizedBox.shrink();
  }
  return CustomPaint(
    painter: _ChronosPackCheckPainter(
      color: data.projection.contentColor ?? tokens.background,
    ),
  );
}

Widget _buildChronosRadioIndicator(
  BuildContext context,
  ChronosTokens tokens,
  ProjectedRadioIndicatorData data,
) {
  return Center(
    child: AnimatedContainer(
      duration: data.duration,
      curve: data.curve,
      width: data.selected ? 12 : 0,
      height: data.selected ? 12 : 0,
      decoration: BoxDecoration(
        color: data.projection.contentColor,
        borderRadius: BorderRadius.circular(2.0),
      ),
    ),
  );
}

Widget _buildChronosPanelFrame(
  BuildContext context,
  ChronosTokens tokens,
  ProjectedPanelFrameData data,
) {
  if (data.title == null && data.trailing == null) {
    return data.child;
  }
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      Row(
        children: <Widget>[
          if (data.title != null)
            Expanded(
              child: DefaultTextStyle(
                style: TextStyle(
                  color: tokens.accent,
                  fontFamily: 'monospace',
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
                child: data.title!,
              ),
            )
          else
            const Spacer(),
          ?data.trailing,
        ],
      ),
      const SizedBox(height: 8),
      Container(height: 1, color: tokens.borderMuted),
      const SizedBox(height: 12),
      data.child,
    ],
  );
}

class _ChronosPackCheckPainter extends CustomPainter {
  final Color color;

  const _ChronosPackCheckPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;

    final Path path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.5)
      ..lineTo(size.width * 0.45, size.height * 0.75)
      ..lineTo(size.width * 0.8, size.height * 0.3);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ChronosPackCheckPainter oldDelegate) {
    return color != oldDelegate.color;
  }
}
