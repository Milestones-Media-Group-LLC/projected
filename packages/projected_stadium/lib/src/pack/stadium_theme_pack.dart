import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../pack/stadium_slots.dart';
import '../projectors/stadium_projectors.dart';
import '../tokens/stadium_tokens.dart';

const Duration _kStadiumMotionDuration = Duration(milliseconds: 110);
const Curve _kStadiumMotionCurve = Curves.easeOutCubic;

final Set<ProjectedSlot<ProjectedStateInterface>> _kInteractiveStadiumSlots =
    <ProjectedSlot<ProjectedStateInterface>>{
      ProjectedSlots.buttonPrimary,
      ProjectedSlots.buttonSecondary,
      ProjectedSlots.buttonOutlined,
      ProjectedSlots.buttonGhost,
      ProjectedSlots.buttonDanger,
      ProjectedSlots.buttonSelected,
      ProjectedSlots.segmentSelected,
      ProjectedSlots.segmentUnselected,
      StadiumSlots.odkActive,
      StadiumSlots.odkInactive,
      StadiumSlots.playTag,
      StadiumSlots.playTagSelected,
    };

/// Adapts [StadiumTokens] slot projections to sideline touch ergonomics vs
/// press-box mouse density.
SurfaceProjection stadiumPlatformAdapter(
  SurfaceProjection projection,
  PlatformTarget target,
  ProjectedSlot<ProjectedStateInterface> slot,
) {
  if (!_kInteractiveStadiumSlots.contains(slot) || projection.padding == null) {
    return projection;
  }

  return projection.copyWith(
    padding: scalePaddingForPlatform(
      projection.padding,
      target,
      config: const PlatformPaddingConfig(
        touchPaddingScale: 1.25,
        mousePaddingScale: 0.9,
      ),
    ),
  );
}

/// Builds a pure-Flutter [TypedProjectedThemePack<StadiumTokens>] tailored for
/// sideline, broadcast, and film-review sports workflows.
TypedProjectedThemePack<StadiumTokens> stadiumThemePack(
  StadiumTokens tokens, {
  String id = 'projected.stadium',
  String? displayName,
  ProjectedMotionPolicy motion = const ProjectedMotionPolicy(
    duration: _kStadiumMotionDuration,
    curve: _kStadiumMotionCurve,
  ),
  PlatformProjectionAdapter? platformAdapter = stadiumPlatformAdapter,
  Iterable<ProjectedPackExtension> extensions =
      const <ProjectedPackExtension>[],
  ProjectedThemePack? fallback,
}) {
  final List<ProjectedPackExtension> extensionList = extensions.toList();
  final bool hasStadiumExtension = extensionList.any(
    (ProjectedPackExtension ext) => ext is StadiumPackExtension,
  );
  final List<ProjectedPackExtension> resolvedExtensions = hasStadiumExtension
      ? List<ProjectedPackExtension>.unmodifiable(extensionList)
      : List<ProjectedPackExtension>.unmodifiable(<ProjectedPackExtension>[
          StadiumPackExtension(preset: tokens.preset),
          ...extensionList,
        ]);

  return ProjectedThemePack.define<StadiumTokens>(
    id: id,
    tokens: tokens,
    registerSlots: _registerStadiumSlots,
    registerParts: _registerStadiumParts,
    options: ProjectedPackOptions(
      displayName: displayName ?? 'Stadium · ${tokens.name}',
      motion: motion,
      platformAdapter: platformAdapter,
      clearPlatformAdapter: platformAdapter == null,
      extensions: resolvedExtensions,
      fallback: fallback,
    ),
  );
}

/// Builds a [stadiumThemePack] from one of the 4 built-in [StadiumPreset]
/// lighting palettes.
TypedProjectedThemePack<StadiumTokens> stadiumThemePackPreset(
  StadiumPreset preset, {
  String id = 'projected.stadium',
  String? displayName,
  ProjectedMotionPolicy motion = const ProjectedMotionPolicy(
    duration: _kStadiumMotionDuration,
    curve: _kStadiumMotionCurve,
  ),
  PlatformProjectionAdapter? platformAdapter = stadiumPlatformAdapter,
  Iterable<ProjectedPackExtension> extensions =
      const <ProjectedPackExtension>[],
  ProjectedThemePack? fallback,
}) {
  return stadiumThemePack(
    StadiumTokens.fromPreset(preset),
    id: id,
    displayName: displayName,
    motion: motion,
    platformAdapter: platformAdapter,
    extensions: extensions,
    fallback: fallback,
  );
}

void _registerStadiumSlots(ProjectedSlotRegistry<StadiumTokens> slots) {
  _registerStadiumButtonAndSurfaceSlots(slots);
  _registerStadiumControlSlots(slots);
  _registerStadiumSportsSlots(slots);
}

void _registerStadiumButtonAndSurfaceSlots(
  ProjectedSlotRegistry<StadiumTokens> slots,
) {
  slots
    ..register<InteractionPhase>(
      ProjectedSlots.buttonPrimary,
      projectStadiumButtonPrimary,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonSecondary,
      projectStadiumButtonSecondary,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonOutlined,
      projectStadiumButtonOutlined,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonGhost,
      projectStadiumButtonGhost,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonDanger,
      projectStadiumButtonDanger,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonSelected,
      projectStadiumButtonSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButton,
      projectStadiumIconButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButtonSelected,
      projectStadiumIconButtonSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButtonDanger,
      projectStadiumIconButtonDanger,
    )
    ..register<InteractionPhase>(ProjectedSlots.surface, projectStadiumSurface)
    ..register<InteractionPhase>(ProjectedSlots.panel, projectStadiumPanel)
    ..register<InteractionPhase>(ProjectedSlots.card, projectStadiumCard)
    ..register<ProjectedTone>(ProjectedSlots.badge, projectStadiumBadge);
}

void _registerStadiumControlSlots(ProjectedSlotRegistry<StadiumTokens> slots) {
  slots
    ..register<InteractionPhase>(
      ProjectedSlots.switchTrackSelected,
      projectStadiumSwitchTrackSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchTrackUnselected,
      projectStadiumSwitchTrackUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchThumbSelected,
      projectStadiumSwitchThumbSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchThumbUnselected,
      projectStadiumSwitchThumbUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.checkboxSelected,
      projectStadiumCheckboxSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.checkboxUnselected,
      projectStadiumCheckboxUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.radioSelected,
      projectStadiumRadioSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.radioUnselected,
      projectStadiumRadioUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentTrack,
      projectStadiumSegmentTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentSelected,
      projectStadiumSegmentSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentUnselected,
      projectStadiumSegmentUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderActiveTrack,
      projectStadiumSliderActiveTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderInactiveTrack,
      projectStadiumSliderInactiveTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderThumb,
      projectStadiumSliderThumb,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.textField,
      projectStadiumTextField,
    );
}

void _registerStadiumSportsSlots(ProjectedSlotRegistry<StadiumTokens> slots) {
  slots
    ..register<StadiumOdkPhase>(StadiumSlots.odkActive, projectStadiumOdkActive)
    ..register<StadiumOdkPhase>(
      StadiumSlots.odkInactive,
      projectStadiumOdkInactive,
    )
    ..register<StadiumLiveStatus>(
      StadiumSlots.liveStatus,
      projectStadiumLiveStatus,
    )
    ..register<StadiumTallyState>(
      StadiumSlots.tallyIndicator,
      projectStadiumTallyIndicator,
    )
    ..register<InteractionPhase>(
      StadiumSlots.scoreboard,
      projectStadiumScoreboard,
    )
    ..register<InteractionPhase>(StadiumSlots.playTag, projectStadiumPlayTag)
    ..register<InteractionPhase>(
      StadiumSlots.playTagSelected,
      projectStadiumPlayTagSelected,
    );
}

void _registerStadiumParts(ProjectedPartRegistry<StadiumTokens> parts) {
  parts
    ..register<ProjectedPanelFrameData>(
      ProjectedParts.panelFrame,
      _buildStadiumPanelFrame,
    )
    ..register<ProjectedSwitchLayoutData>(
      ProjectedParts.switchLayout,
      _buildStadiumSwitchLayout,
    )
    ..register<ProjectedCheckboxIndicatorData>(
      ProjectedParts.checkboxIndicator,
      _buildStadiumCheckboxIndicator,
    )
    ..register<ProjectedRadioIndicatorData>(
      ProjectedParts.radioIndicator,
      _buildStadiumRadioIndicator,
    );
}

Widget _buildStadiumPanelFrame(
  BuildContext context,
  StadiumTokens tokens,
  ProjectedPanelFrameData data,
) {
  final Color stripeColor = data.isCard ? tokens.secondary : tokens.primary;
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      if (data.title != null || data.trailing != null) ...<Widget>[
        Row(
          children: <Widget>[
            Container(
              width: 3.0,
              height: 14.0,
              decoration: BoxDecoration(
                color: stripeColor,
                borderRadius: BorderRadius.circular(2.0),
              ),
            ),
            const SizedBox(width: 8.0),
            if (data.title != null)
              Expanded(
                child: DefaultTextStyle(
                  style: TextStyle(
                    color: tokens.foreground,
                    fontSize: 12.0,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.0,
                  ),
                  child: data.title!,
                ),
              )
            else
              const Spacer(),
            ?data.trailing,
          ],
        ),
        const SizedBox(height: 8.0),
        Container(height: 1.0, color: tokens.borderSubtle),
        const SizedBox(height: 10.0),
      ],
      data.child,
    ],
  );
}

Widget _buildStadiumSwitchLayout(
  BuildContext context,
  StadiumTokens tokens,
  ProjectedSwitchLayoutData data,
) {
  return ProjectedSurface(
    projection: data.trackProjection,
    child: SizedBox(
      width: 52.0,
      height: 28.0,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          AnimatedPositioned(
            duration: data.duration,
            curve: data.curve,
            left: data.selected ? 28.0 : 4.0,
            width: 20.0,
            height: 20.0,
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

Widget _buildStadiumCheckboxIndicator(
  BuildContext context,
  StadiumTokens tokens,
  ProjectedCheckboxIndicatorData data,
) {
  if (!data.selected) {
    return const SizedBox.shrink();
  }
  return CustomPaint(
    painter: _StadiumCheckPainter(
      color: data.projection.contentColor ?? tokens.onPrimary,
    ),
  );
}

Widget _buildStadiumRadioIndicator(
  BuildContext context,
  StadiumTokens tokens,
  ProjectedRadioIndicatorData data,
) {
  return Center(
    child: AnimatedContainer(
      duration: data.duration,
      curve: data.curve,
      width: data.selected ? 9.0 : 0.0,
      height: data.selected ? 9.0 : 0.0,
      decoration: BoxDecoration(
        color: data.projection.contentColor ?? tokens.primary,
        borderRadius: BorderRadius.circular(2.0),
      ),
    ),
  );
}

class _StadiumCheckPainter extends CustomPainter {
  final Color color;

  const _StadiumCheckPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.square
      ..strokeJoin = StrokeJoin.miter
      ..style = PaintingStyle.stroke;

    final Path path = Path()
      ..moveTo(size.width * 0.22, size.height * 0.52)
      ..lineTo(size.width * 0.44, size.height * 0.74)
      ..lineTo(size.width * 0.78, size.height * 0.28);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_StadiumCheckPainter oldDelegate) =>
      oldDelegate.color != color;
}
