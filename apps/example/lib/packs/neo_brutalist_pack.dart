import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

const ProjectedSlot<InteractionPhase> neoBrutalistCalloutSlot =
    ProjectedSlot<InteractionPhase>(
      'neo_brutalist.callout',
      defaultStates: InteractionPhase.values,
    );

@immutable
class NeoBrutalistGridExtension extends ProjectedPackExtension {
  final double strokeWidth;
  final double hardShadowOffset;
  final String manifestoLabel;

  const NeoBrutalistGridExtension({
    this.strokeWidth = 2.5,
    this.hardShadowOffset = 4.0,
    this.manifestoLabel = 'RAW GEOMETRY // 0PX RADIUS',
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NeoBrutalistGridExtension &&
        other.strokeWidth == strokeWidth &&
        other.hardShadowOffset == hardShadowOffset &&
        other.manifestoLabel == manifestoLabel;
  }

  @override
  int get hashCode =>
      Object.hash(strokeWidth, hardShadowOffset, manifestoLabel);
}

@immutable
class NeoBrutalistTokens {
  final Color paper;
  final Color surfaceAlt;
  final Color ink;
  final Color mutedInk;
  final Color acidYellow;
  final Color cobalt;
  final Color coral;
  final Color mint;
  final Color violet;
  final Color onDark;

  const NeoBrutalistTokens({
    this.paper = const Color(0xFFFFFDF4),
    this.surfaceAlt = const Color(0xFFF3EFE0),
    this.ink = const Color(0xFF111111),
    this.mutedInk = const Color(0xFF55524B),
    this.acidYellow = const Color(0xFFFFE600),
    this.cobalt = const Color(0xFF2855FF),
    this.coral = const Color(0xFFFF3B30),
    this.mint = const Color(0xFF00C853),
    this.violet = const Color(0xFF9D4EDD),
    this.onDark = const Color(0xFFFFFFFF),
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NeoBrutalistTokens &&
        other.paper == paper &&
        other.surfaceAlt == surfaceAlt &&
        other.ink == ink &&
        other.mutedInk == mutedInk &&
        other.acidYellow == acidYellow &&
        other.cobalt == cobalt &&
        other.coral == coral &&
        other.mint == mint &&
        other.violet == violet &&
        other.onDark == onDark;
  }

  @override
  int get hashCode => Object.hash(
    paper,
    surfaceAlt,
    ink,
    mutedInk,
    acidYellow,
    cobalt,
    coral,
    mint,
    violet,
    onDark,
  );
}

TypedProjectedThemePack<NeoBrutalistTokens> neoBrutalistThemePack({
  NeoBrutalistTokens tokens = const NeoBrutalistTokens(),
  String id = 'example.neo_brutalist',
  String displayName = 'Neo-Brutalist (Custom)',
}) {
  return ProjectedThemePack.define<NeoBrutalistTokens>(
    id: id,
    tokens: tokens,
    registerSlots: _registerNeoBrutalistSlots,
    registerParts: _registerNeoBrutalistParts,
    options: const ProjectedPackOptions(
      motion: ProjectedMotionPolicy(
        duration: Duration(milliseconds: 80),
        curve: Curves.easeOutExpo,
        overrideProjectorMotion: true,
      ),
      platformAdapter: _neoBrutalistPlatformAdapter,
      extensions: <ProjectedPackExtension>[NeoBrutalistGridExtension()],
    ),
  ).customize(options: ProjectedPackOptions(displayName: displayName));
}

SurfaceProjection _neoBrutalistPlatformAdapter(
  SurfaceProjection projection,
  PlatformTarget target,
  ProjectedSlot<ProjectedStateInterface> slot,
) {
  final EdgeInsetsGeometry? adapted = scalePaddingForPlatform(
    projection.padding,
    target,
    config: const PlatformPaddingConfig(
      touchPaddingScale: 1.15,
      mousePaddingScale: 0.90,
    ),
  );
  if (adapted == projection.padding) {
    return projection;
  }
  return projection.copyWith(padding: adapted);
}

void _registerNeoBrutalistSlots(
  ProjectedSlotRegistry<NeoBrutalistTokens> slots,
) {
  slots
    ..register<InteractionPhase>(
      ProjectedSlots.buttonPrimary,
      _projectNeoButtonPrimary,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonSecondary,
      _projectNeoButtonSecondary,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonOutlined,
      _projectNeoButtonOutlined,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonGhost,
      _projectNeoButtonGhost,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonDanger,
      _projectNeoButtonDanger,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonSelected,
      _projectNeoButtonSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButton,
      _projectNeoIconButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButtonSelected,
      _projectNeoIconButtonSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButtonDanger,
      _projectNeoIconButtonDanger,
    )
    ..register<InteractionPhase>(ProjectedSlots.surface, _projectNeoPanel)
    ..register<InteractionPhase>(ProjectedSlots.panel, _projectNeoPanel)
    ..register<InteractionPhase>(ProjectedSlots.card, _projectNeoCard)
    ..register<ProjectedTone>(ProjectedSlots.badge, _projectNeoBadge)
    ..register<InteractionPhase>(
      ProjectedSlots.switchTrackSelected,
      _projectNeoSwitchTrackSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchTrackUnselected,
      _projectNeoSwitchTrackUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchThumbSelected,
      _projectNeoSwitchThumb,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchThumbUnselected,
      _projectNeoSwitchThumb,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.checkboxSelected,
      _projectNeoCheckboxSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.checkboxUnselected,
      _projectNeoCheckboxUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.radioSelected,
      _projectNeoRadioSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.radioUnselected,
      _projectNeoRadioUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentTrack,
      _projectNeoSegmentTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentSelected,
      _projectNeoSegmentSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentUnselected,
      _projectNeoSegmentUnselected,
    )
    ..register<InteractionPhase>(neoBrutalistCalloutSlot, _projectNeoCallout);
}

void _registerNeoBrutalistParts(
  ProjectedPartRegistry<NeoBrutalistTokens> parts,
) {
  parts
    ..register<ProjectedCheckboxIndicatorData>(
      ProjectedParts.checkboxIndicator,
      _buildNeoCheckboxIndicator,
    )
    ..register<ProjectedRadioIndicatorData>(
      ProjectedParts.radioIndicator,
      _buildNeoRadioIndicator,
    )
    ..register<ProjectedSwitchLayoutData>(
      ProjectedParts.switchLayout,
      _buildNeoSwitchLayout,
    )
    ..register<ProjectedPanelFrameData>(
      ProjectedParts.panelFrame,
      _buildNeoPanelFrame,
    );
}

List<BoxShadow> _hardShadow(Color ink, InteractionPhase phase) {
  if (phase == InteractionPhase.disabled) {
    return const <BoxShadow>[];
  }
  final double offset = phase == InteractionPhase.pressed ? 1.5 : 4.0;
  return <BoxShadow>[
    BoxShadow(color: ink, offset: Offset(offset, offset), blurRadius: 0),
  ];
}

SurfaceProjection _projectNeoButtonBase(
  NeoBrutalistTokens tokens,
  InteractionPhase phase, {
  required Color fill,
  required Color fg,
  EdgeInsetsGeometry padding = const EdgeInsets.symmetric(
    horizontal: 18,
    vertical: 12,
  ),
}) {
  final Color effectiveFill = phase == InteractionPhase.disabled
      ? tokens.surfaceAlt
      : (phase == InteractionPhase.hovered
            ? Color.lerp(fill, tokens.onDark, 0.14)!
            : fill);
  final Color effectiveFg = phase == InteractionPhase.disabled
      ? tokens.mutedInk
      : fg;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: effectiveFill,
      border: Border.all(
        color: phase == InteractionPhase.disabled
            ? tokens.mutedInk
            : tokens.ink,
        width: 2.5,
      ),
      boxShadow: _hardShadow(tokens.ink, phase),
    ),
    contentColor: effectiveFg,
    textStyle: TextStyle(
      color: effectiveFg,
      fontWeight: FontWeight.w900,
      fontSize: 13,
      letterSpacing: 0.7,
    ),
    padding: padding,
    scale: phase == InteractionPhase.pressed ? 0.98 : 1.0,
  );
}

SurfaceProjection _projectNeoButtonPrimary(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return _projectNeoButtonBase(
    tokens,
    phase,
    fill: tokens.acidYellow,
    fg: tokens.ink,
  );
}

SurfaceProjection _projectNeoButtonSecondary(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return _projectNeoButtonBase(
    tokens,
    phase,
    fill: tokens.cobalt,
    fg: tokens.onDark,
  );
}

SurfaceProjection _projectNeoButtonOutlined(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return _projectNeoButtonBase(
    tokens,
    phase,
    fill: tokens.paper,
    fg: tokens.ink,
  );
}

SurfaceProjection _projectNeoButtonGhost(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  final Color fill = phase == InteractionPhase.hovered
      ? tokens.surfaceAlt
      : const Color(0x00000000);
  final Color fg = phase == InteractionPhase.disabled
      ? tokens.mutedInk
      : tokens.ink;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: fill,
      border:
          phase == InteractionPhase.focused || phase == InteractionPhase.hovered
          ? Border.all(color: tokens.ink, width: 2.0)
          : null,
    ),
    contentColor: fg,
    textStyle: TextStyle(
      color: fg,
      fontWeight: FontWeight.w800,
      fontSize: 13,
      letterSpacing: 0.5,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
  );
}

SurfaceProjection _projectNeoButtonDanger(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return _projectNeoButtonBase(
    tokens,
    phase,
    fill: tokens.coral,
    fg: tokens.onDark,
  );
}

SurfaceProjection _projectNeoButtonSelected(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return _projectNeoButtonBase(
    tokens,
    phase,
    fill: tokens.ink,
    fg: tokens.acidYellow,
  );
}

SurfaceProjection _projectNeoIconButton(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return _projectNeoButtonBase(
    tokens,
    phase,
    fill: tokens.paper,
    fg: tokens.ink,
    padding: const EdgeInsets.all(8),
  );
}

SurfaceProjection _projectNeoIconButtonSelected(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return _projectNeoButtonBase(
    tokens,
    phase,
    fill: tokens.violet,
    fg: tokens.onDark,
    padding: const EdgeInsets.all(8),
  );
}

SurfaceProjection _projectNeoIconButtonDanger(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return _projectNeoButtonBase(
    tokens,
    phase,
    fill: tokens.coral,
    fg: tokens.onDark,
    padding: const EdgeInsets.all(8),
  );
}

SurfaceProjection _projectNeoPanel(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.paper,
      border: Border.all(color: tokens.ink, width: 2.5),
      boxShadow: _hardShadow(tokens.ink, phase),
    ),
    contentColor: tokens.ink,
    textStyle: TextStyle(
      color: tokens.ink,
      fontWeight: FontWeight.w600,
      fontSize: 14,
    ),
    padding: const EdgeInsets.all(16),
  );
}

SurfaceProjection _projectNeoCard(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surfaceAlt,
      border: Border.all(color: tokens.ink, width: 2.5),
      boxShadow: _hardShadow(tokens.ink, phase),
    ),
    contentColor: tokens.ink,
    textStyle: TextStyle(
      color: tokens.ink,
      fontWeight: FontWeight.w600,
      fontSize: 14,
    ),
    padding: const EdgeInsets.all(16),
  );
}

SurfaceProjection _projectNeoBadge(
  NeoBrutalistTokens tokens,
  ProjectedTone tone,
) {
  final (Color fill, Color fg) = switch (tone) {
    ProjectedTone.neutral => (tokens.surfaceAlt, tokens.ink),
    ProjectedTone.accent => (tokens.acidYellow, tokens.ink),
    ProjectedTone.info => (tokens.cobalt, tokens.onDark),
    ProjectedTone.success => (tokens.mint, tokens.ink),
    ProjectedTone.warning => (tokens.violet, tokens.onDark),
    ProjectedTone.danger => (tokens.coral, tokens.onDark),
  };
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: fill,
      border: Border.all(color: tokens.ink, width: 2.0),
      boxShadow: <BoxShadow>[
        BoxShadow(color: tokens.ink, offset: const Offset(2, 2), blurRadius: 0),
      ],
    ),
    contentColor: fg,
    textStyle: TextStyle(
      color: fg,
      fontWeight: FontWeight.w900,
      fontSize: 11,
      letterSpacing: 0.6,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
  );
}

SurfaceProjection _projectNeoSwitchTrackSelected(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled
          ? tokens.surfaceAlt
          : tokens.mint,
      border: Border.all(color: tokens.ink, width: 2.5),
      boxShadow: <BoxShadow>[
        BoxShadow(color: tokens.ink, offset: const Offset(2, 2), blurRadius: 0),
      ],
    ),
  );
}

SurfaceProjection _projectNeoSwitchTrackUnselected(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.paper,
      border: Border.all(color: tokens.ink, width: 2.5),
    ),
  );
}

SurfaceProjection _projectNeoSwitchThumb(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.ink,
      border: Border.all(color: tokens.paper, width: 1.5),
    ),
  );
}

SurfaceProjection _projectNeoCheckboxSelected(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.acidYellow,
      border: Border.all(color: tokens.ink, width: 2.5),
      boxShadow: <BoxShadow>[
        BoxShadow(color: tokens.ink, offset: const Offset(2, 2), blurRadius: 0),
      ],
    ),
    contentColor: tokens.ink,
  );
}

SurfaceProjection _projectNeoCheckboxUnselected(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.paper,
      border: Border.all(color: tokens.ink, width: 2.5),
    ),
    contentColor: tokens.ink,
  );
}

SurfaceProjection _projectNeoRadioSelected(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.acidYellow,
      border: Border.all(color: tokens.ink, width: 2.5),
    ),
    contentColor: tokens.ink,
  );
}

SurfaceProjection _projectNeoRadioUnselected(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.paper,
      border: Border.all(color: tokens.ink, width: 2.5),
    ),
    contentColor: tokens.ink,
  );
}

SurfaceProjection _projectNeoSegmentTrack(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surfaceAlt,
      border: Border.all(color: tokens.ink, width: 2.5),
      boxShadow: <BoxShadow>[
        BoxShadow(color: tokens.ink, offset: const Offset(3, 3), blurRadius: 0),
      ],
    ),
    padding: const EdgeInsets.all(4.0),
    duration: Duration.zero,
  );
}

SurfaceProjection _projectNeoSegmentSelected(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.ink,
      border: Border.all(color: tokens.ink, width: 2.0),
    ),
    contentColor: tokens.acidYellow,
    textStyle: TextStyle(
      color: tokens.acidYellow,
      fontWeight: FontWeight.w900,
      fontSize: 12,
      letterSpacing: 0.6,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
  );
}

SurfaceProjection _projectNeoSegmentUnselected(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.hovered
          ? tokens.acidYellow.withAlpha(110)
          : tokens.paper,
      border: Border.all(color: tokens.ink, width: 1.5),
    ),
    contentColor: tokens.ink,
    textStyle: TextStyle(
      color: tokens.ink,
      fontWeight: FontWeight.w700,
      fontSize: 12,
      letterSpacing: 0.4,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
  );
}

SurfaceProjection _projectNeoCallout(
  NeoBrutalistTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.pressed
          ? tokens.mint
          : (phase == InteractionPhase.hovered
                ? tokens.violet
                : tokens.acidYellow),
      border: Border.all(color: tokens.ink, width: 2.5),
      boxShadow: _hardShadow(tokens.ink, phase),
    ),
    contentColor: phase == InteractionPhase.hovered
        ? tokens.onDark
        : tokens.ink,
    textStyle: TextStyle(
      color: phase == InteractionPhase.hovered ? tokens.onDark : tokens.ink,
      fontWeight: FontWeight.w900,
      fontSize: 13,
      letterSpacing: 0.5,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    scale: phase == InteractionPhase.pressed ? 0.99 : 1.0,
  );
}

Widget _buildNeoCheckboxIndicator(
  BuildContext context,
  NeoBrutalistTokens tokens,
  ProjectedCheckboxIndicatorData data,
) {
  if (!data.selected) {
    return const SizedBox.shrink();
  }
  return CustomPaint(painter: _NeoBrutalistCrossPainter(color: tokens.ink));
}

Widget _buildNeoRadioIndicator(
  BuildContext context,
  NeoBrutalistTokens tokens,
  ProjectedRadioIndicatorData data,
) {
  return Center(
    child: Transform.rotate(
      angle: 0.785398,
      child: AnimatedContainer(
        duration: data.duration,
        curve: data.curve,
        width: data.selected ? 10 : 0,
        height: data.selected ? 10 : 0,
        color: tokens.ink,
      ),
    ),
  );
}

Widget _buildNeoSwitchLayout(
  BuildContext context,
  NeoBrutalistTokens tokens,
  ProjectedSwitchLayoutData data,
) {
  return ProjectedSurface(
    projection: data.trackProjection,
    child: SizedBox(
      width: 54,
      height: 28,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          AnimatedPositioned(
            duration: data.duration,
            curve: data.curve,
            left: data.selected ? 27 : 3,
            width: 22,
            height: 20,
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

Widget _buildNeoPanelFrame(
  BuildContext context,
  NeoBrutalistTokens tokens,
  ProjectedPanelFrameData data,
) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: data.isCard ? tokens.cobalt : tokens.acidYellow,
          border: Border.all(color: tokens.ink, width: 2.0),
        ),
        child: Row(
          children: <Widget>[
            Expanded(
              child: DefaultTextStyle(
                style: TextStyle(
                  color: data.isCard ? tokens.onDark : tokens.ink,
                  fontWeight: FontWeight.w900,
                  fontSize: 12,
                  letterSpacing: 0.9,
                ),
                child: data.title ?? const Text('CUSTOM PACK'),
              ),
            ),
            ?data.trailing,
          ],
        ),
      ),
      const SizedBox(height: 12),
      data.child,
    ],
  );
}

class _NeoBrutalistCrossPainter extends CustomPainter {
  final Color color;

  const _NeoBrutalistCrossPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 2.6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;

    canvas.drawLine(
      Offset(size.width * 0.22, size.height * 0.22),
      Offset(size.width * 0.78, size.height * 0.78),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.78, size.height * 0.22),
      Offset(size.width * 0.22, size.height * 0.78),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _NeoBrutalistCrossPainter oldDelegate) {
    return color != oldDelegate.color;
  }
}
