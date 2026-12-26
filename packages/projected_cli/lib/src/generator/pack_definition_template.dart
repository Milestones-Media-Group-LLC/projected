const String kPackDefinitionTemplate = r'''
{{FLUTTERWIDGETSIMPORT}}
{{PROJECTEDIMPORT}}

import '{{PROJECTORSFILENAME}}';
import '{{TOKENSFILENAME}}';

TypedProjectedThemePack<{{TOKENSCLASS}}> {{VARIABLEPREFIX}}ThemePack({
  {{TOKENSCLASS}} tokens = const {{TOKENSCLASS}}(),
  String id = '{{PACKNAME}}',
  String displayName = '{{CLASSPREFIX}}',
  ProjectedMotionPolicy motion = const ProjectedMotionPolicy(),
  PlatformProjectionAdapter? platformAdapter =
      ProjectedPlatformAdapters.standard,
  Iterable<ProjectedPackExtension> extensions =
      const <ProjectedPackExtension>[],
  ProjectedThemePack? fallback,
}) {
  return ProjectedThemePack.define<{{TOKENSCLASS}}>(
    id: id,
    tokens: tokens,
    registerSlots: _registerSlots,
    registerParts: _registerParts,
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

void _registerSlots(ProjectedSlotRegistry<{{TOKENSCLASS}}> slots) {
  slots
    ..register<InteractionPhase>(
      ProjectedSlots.buttonPrimary,
      project{{CLASSPREFIX}}ButtonPrimary,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonSecondary,
      project{{CLASSPREFIX}}ButtonSecondary,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonOutlined,
      project{{CLASSPREFIX}}ButtonOutlined,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonGhost,
      project{{CLASSPREFIX}}ButtonGhost,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonDanger,
      project{{CLASSPREFIX}}ButtonDanger,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonSelected,
      project{{CLASSPREFIX}}ButtonSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButton,
      project{{CLASSPREFIX}}IconButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButtonSelected,
      project{{CLASSPREFIX}}IconButtonSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButtonDanger,
      project{{CLASSPREFIX}}IconButtonDanger,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.surface,
      project{{CLASSPREFIX}}Panel,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.panel,
      project{{CLASSPREFIX}}Panel,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.card,
      project{{CLASSPREFIX}}Card,
    )
    ..register<ProjectedTone>(
      ProjectedSlots.badge,
      project{{CLASSPREFIX}}Badge,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchTrackSelected,
      project{{CLASSPREFIX}}SwitchTrackSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchTrackUnselected,
      project{{CLASSPREFIX}}SwitchTrackUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchThumbSelected,
      project{{CLASSPREFIX}}SwitchThumb,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchThumbUnselected,
      project{{CLASSPREFIX}}SwitchThumb,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.checkboxSelected,
      project{{CLASSPREFIX}}CheckboxSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.checkboxUnselected,
      project{{CLASSPREFIX}}CheckboxUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.radioSelected,
      project{{CLASSPREFIX}}RadioSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.radioUnselected,
      project{{CLASSPREFIX}}RadioUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentTrack,
      project{{CLASSPREFIX}}SegmentTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentSelected,
      project{{CLASSPREFIX}}SegmentSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentUnselected,
      project{{CLASSPREFIX}}SegmentUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderActiveTrack,
      project{{CLASSPREFIX}}SliderActiveTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderInactiveTrack,
      project{{CLASSPREFIX}}SliderInactiveTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderThumb,
      project{{CLASSPREFIX}}SliderThumb,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.textField,
      project{{CLASSPREFIX}}TextField,
    )
    ..register<InteractionPhase>(
      {{BANNERSLOT}},
      project{{CLASSPREFIX}}Banner,
    );
}

void _registerParts(ProjectedPartRegistry<{{TOKENSCLASS}}> parts) {
  parts.register<ProjectedPanelFrameData>(
    ProjectedParts.panelFrame,
    _buildPanelFrame,
  );
}

Widget _buildPanelFrame(
  BuildContext context,
  {{TOKENSCLASS}} tokens,
  ProjectedPanelFrameData data,
) {
  if (data.title == null && data.trailing == null) {
    return data.child;
  }
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      Row(
        children: <Widget>[
          if (data.title != null)
            Expanded(
              child: DefaultTextStyle(
                style: TextStyle(
                  color: tokens.foreground,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
                child: data.title!,
              ),
            )
          else
            const Spacer(),
          ?data.trailing,
        ],
      ),
      const SizedBox(height: 10),
      data.child,
    ],
  );
}
''';
