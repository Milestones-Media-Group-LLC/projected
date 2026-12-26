const String kPackTokensTemplate = r'''
{{FLUTTERWIDGETSIMPORT}}

@immutable
class {{TOKENSCLASS}} {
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

  const {{TOKENSCLASS}}({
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

  {{TOKENSCLASS}} copyWith({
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
    return {{TOKENSCLASS}}(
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
    return other is {{TOKENSCLASS}} &&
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

const String kPackBarrelTemplate = r'''
export '{{TOKENSFILENAME}}';
export '{{PROJECTORSFILENAME}}';
export '{{PACKFILENAME}}';
''';
