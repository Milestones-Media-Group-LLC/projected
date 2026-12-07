import 'package:dart_style/dart_style.dart';

class PackScaffoldFiles {
  final String packName;
  final String classPrefix;
  final String variablePrefix;
  final Map<String, String> files;

  const PackScaffoldFiles({
    required this.packName,
    required this.classPrefix,
    required this.variablePrefix,
    required this.files,
  });
}

class PackScaffoldEmitter {
  static final RegExp _identifierPattern = RegExp(r'^[a-z][a-z0-9_]*$');

  static const String _flutterWidgetsImport =
      "import 'package:"
      "flutter/widgets.dart';";
  static const String _projectedImport =
      "import 'package:"
      "projected/projected.dart';";

  final DartFormatter _formatter = DartFormatter(
    languageVersion: DartFormatter.latestLanguageVersion,
  );

  PackScaffoldFiles emit(String packName) {
    if (!_identifierPattern.hasMatch(packName)) {
      throw ArgumentError.value(
        packName,
        'packName',
        'Expected lowercase snake_case identifier matching ^[a-z][a-z0-9_]*\$.',
      );
    }

    final List<String> segments = packName
        .split('_')
        .where((String s) => s.isNotEmpty)
        .toList();
    final String classPrefix = segments
        .map((String s) => '${s[0].toUpperCase()}${s.substring(1)}')
        .join();
    final String variablePrefix =
        '${classPrefix[0].toLowerCase()}${classPrefix.substring(1)}';

    final String tokensFileName = '${packName}_tokens.dart';
    final String projectorsFileName = '${packName}_projectors.dart';
    final String packFileName = '${packName}_theme_pack.dart';
    final String barrelFileName = '$packName.dart';

    final Map<String, String> files = <String, String>{
      tokensFileName: _formatter.format(
        _buildTokensSource(classPrefix: classPrefix),
      ),
      projectorsFileName: _formatter.format(
        _buildProjectorsSource(
          packName: packName,
          classPrefix: classPrefix,
          variablePrefix: variablePrefix,
          tokensFileName: tokensFileName,
        ),
      ),
      packFileName: _formatter.format(
        _buildThemePackSource(
          packName: packName,
          classPrefix: classPrefix,
          variablePrefix: variablePrefix,
          tokensFileName: tokensFileName,
          projectorsFileName: projectorsFileName,
        ),
      ),
      barrelFileName: _formatter.format(
        _buildBarrelSource(
          tokensFileName: tokensFileName,
          projectorsFileName: projectorsFileName,
          packFileName: packFileName,
        ),
      ),
    };

    return PackScaffoldFiles(
      packName: packName,
      classPrefix: classPrefix,
      variablePrefix: variablePrefix,
      files: Map<String, String>.unmodifiable(files),
    );
  }

  String _buildTokensSource({required String classPrefix}) {
    final String tokensClass = '${classPrefix}Tokens';
    return '''
$_flutterWidgetsImport

@immutable
class $tokensClass {
  final Color background;
  final Color surface;
  final Color surfaceAlt;
  final Color border;
  final Color primary;
  final Color onPrimary;
  final Color accent;
  final Color foreground;
  final Color mutedForeground;
  final Color danger;
  final Color onDanger;
  final double radius;
  final double borderWidth;

  const $tokensClass({
    this.background = const Color(0xFF0E1116),
    this.surface = const Color(0xFF161B22),
    this.surfaceAlt = const Color(0xFF21262D),
    this.border = const Color(0xFF30363D),
    this.primary = const Color(0xFF58A6FF),
    this.onPrimary = const Color(0xFF0E1116),
    this.accent = const Color(0xFF3FB950),
    this.foreground = const Color(0xFFF0F6FC),
    this.mutedForeground = const Color(0xFF8B949E),
    this.danger = const Color(0xFFF85149),
    this.onDanger = const Color(0xFFFFFFFF),
    this.radius = 8.0,
    this.borderWidth = 1.5,
  });

  $tokensClass copyWith({
    Color? background,
    Color? surface,
    Color? surfaceAlt,
    Color? border,
    Color? primary,
    Color? onPrimary,
    Color? accent,
    Color? foreground,
    Color? mutedForeground,
    Color? danger,
    Color? onDanger,
    double? radius,
    double? borderWidth,
  }) {
    return $tokensClass(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      border: border ?? this.border,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      accent: accent ?? this.accent,
      foreground: foreground ?? this.foreground,
      mutedForeground: mutedForeground ?? this.mutedForeground,
      danger: danger ?? this.danger,
      onDanger: onDanger ?? this.onDanger,
      radius: radius ?? this.radius,
      borderWidth: borderWidth ?? this.borderWidth,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is $tokensClass &&
        other.background == background &&
        other.surface == surface &&
        other.surfaceAlt == surfaceAlt &&
        other.border == border &&
        other.primary == primary &&
        other.onPrimary == onPrimary &&
        other.accent == accent &&
        other.foreground == foreground &&
        other.mutedForeground == mutedForeground &&
        other.danger == danger &&
        other.onDanger == onDanger &&
        other.radius == radius &&
        other.borderWidth == borderWidth;
  }

  @override
  int get hashCode => Object.hash(
    background,
    surface,
    surfaceAlt,
    border,
    primary,
    onPrimary,
    accent,
    foreground,
    mutedForeground,
    danger,
    onDanger,
    radius,
    borderWidth,
  );
}
''';
  }

  String _buildProjectorsSource({
    required String packName,
    required String classPrefix,
    required String variablePrefix,
    required String tokensFileName,
  }) {
    final String tokensClass = '${classPrefix}Tokens';
    final String bannerSlot = '${variablePrefix}BannerSlot';

    return '''
$_flutterWidgetsImport
$_projectedImport

import '$tokensFileName';

const ProjectedSlot<InteractionPhase> $bannerSlot =
    ProjectedSlot<InteractionPhase>(
      '$packName.banner',
      defaultStates: InteractionPhase.values,
    );

SurfaceProjection project${classPrefix}ButtonPrimary(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}ButtonSecondary(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}ButtonOutlined(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}ButtonGhost(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}ButtonDanger(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}ButtonSelected(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}IconButton(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}IconButtonSelected(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}IconButtonDanger(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}Panel(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}Card(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}Badge(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}SwitchTrackSelected(
  $tokensClass tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.disabled ? tokens.surfaceAlt : tokens.primary,
      borderRadius: BorderRadius.circular(999),
    ),
  );
}

SurfaceProjection project${classPrefix}SwitchTrackUnselected(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}SwitchThumb(
  $tokensClass tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.foreground,
      shape: BoxShape.circle,
    ),
  );
}

SurfaceProjection project${classPrefix}CheckboxSelected(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}CheckboxUnselected(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}RadioSelected(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}RadioUnselected(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}SegmentTrack(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}SegmentSelected(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}SegmentUnselected(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}SliderActiveTrack(
  $tokensClass tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.primary,
      borderRadius: BorderRadius.circular(999),
    ),
  );
}

SurfaceProjection project${classPrefix}SliderInactiveTrack(
  $tokensClass tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surfaceAlt,
      borderRadius: BorderRadius.circular(999),
    ),
  );
}

SurfaceProjection project${classPrefix}SliderThumb(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}TextField(
  $tokensClass tokens,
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

SurfaceProjection project${classPrefix}Banner(
  $tokensClass tokens,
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
  }

  String _buildThemePackSource({
    required String packName,
    required String classPrefix,
    required String variablePrefix,
    required String tokensFileName,
    required String projectorsFileName,
  }) {
    final String tokensClass = '${classPrefix}Tokens';
    final String bannerSlot = '${variablePrefix}BannerSlot';

    return '''
$_flutterWidgetsImport
$_projectedImport

import '$projectorsFileName';
import '$tokensFileName';

TypedProjectedThemePack<$tokensClass> ${variablePrefix}ThemePack({
  $tokensClass tokens = const $tokensClass(),
  String id = '$packName',
  String displayName = '$classPrefix',
  ProjectedMotionPolicy motion = const ProjectedMotionPolicy(),
  PlatformProjectionAdapter? platformAdapter =
      ProjectedPlatformAdapters.standard,
  Iterable<ProjectedPackExtension> extensions =
      const <ProjectedPackExtension>[],
  ProjectedThemePack? fallback,
}) {
  return ProjectedThemePack.define<$tokensClass>(
    id: id,
    displayName: displayName,
    tokens: tokens,
    motion: motion,
    platformAdapter: platformAdapter,
    extensions: extensions,
    fallback: fallback,
    registerSlots: _registerSlots,
    registerParts: _registerParts,
  );
}

void _registerSlots(ProjectedSlotRegistry<$tokensClass> slots) {
  slots
    ..register<InteractionPhase>(
      ProjectedSlots.buttonPrimary,
      project${classPrefix}ButtonPrimary,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonSecondary,
      project${classPrefix}ButtonSecondary,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonOutlined,
      project${classPrefix}ButtonOutlined,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonGhost,
      project${classPrefix}ButtonGhost,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonDanger,
      project${classPrefix}ButtonDanger,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.buttonSelected,
      project${classPrefix}ButtonSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButton,
      project${classPrefix}IconButton,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButtonSelected,
      project${classPrefix}IconButtonSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.iconButtonDanger,
      project${classPrefix}IconButtonDanger,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.surface,
      project${classPrefix}Panel,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.panel,
      project${classPrefix}Panel,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.card,
      project${classPrefix}Card,
    )
    ..register<ProjectedTone>(
      ProjectedSlots.badge,
      project${classPrefix}Badge,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchTrackSelected,
      project${classPrefix}SwitchTrackSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchTrackUnselected,
      project${classPrefix}SwitchTrackUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchThumbSelected,
      project${classPrefix}SwitchThumb,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.switchThumbUnselected,
      project${classPrefix}SwitchThumb,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.checkboxSelected,
      project${classPrefix}CheckboxSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.checkboxUnselected,
      project${classPrefix}CheckboxUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.radioSelected,
      project${classPrefix}RadioSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.radioUnselected,
      project${classPrefix}RadioUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentTrack,
      project${classPrefix}SegmentTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentSelected,
      project${classPrefix}SegmentSelected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.segmentUnselected,
      project${classPrefix}SegmentUnselected,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderActiveTrack,
      project${classPrefix}SliderActiveTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderInactiveTrack,
      project${classPrefix}SliderInactiveTrack,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.sliderThumb,
      project${classPrefix}SliderThumb,
    )
    ..register<InteractionPhase>(
      ProjectedSlots.textField,
      project${classPrefix}TextField,
    )
    ..register<InteractionPhase>(
      $bannerSlot,
      project${classPrefix}Banner,
    );
}

void _registerParts(ProjectedPartRegistry<$tokensClass> parts) {
  parts.register<ProjectedPanelFrameData>(
    ProjectedParts.panelFrame,
    _buildPanelFrame,
  );
}

Widget _buildPanelFrame(
  BuildContext context,
  $tokensClass tokens,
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
  }

  String _buildBarrelSource({
    required String tokensFileName,
    required String projectorsFileName,
    required String packFileName,
  }) {
    return '''
export '$tokensFileName';
export '$projectorsFileName';
export '$packFileName';
''';
  }
}
