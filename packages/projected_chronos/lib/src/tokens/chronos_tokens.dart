import 'package:flutter/widgets.dart';

/// Immutable color and telemetry palette driving the Chronos design system.
@immutable
final class ChronosTokens {
  final String name;
  final Color background;
  final Color surface;
  final Color surfaceVariant;
  final Color borderMuted;
  final Color borderBright;
  final Color accent; // Primary action / Reticle
  final Color accentSecondary; // Secondary telemetry
  final Color accentTertiary; // Tertiary / Warning
  final Color accentSuccess; // System OK
  final Color accentDanger; // Critical / Abort
  final Color foreground; // High-contrast readout
  final Color foregroundMuted; // Dim telemetry subtext

  const ChronosTokens({
    required this.name,
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.borderMuted,
    required this.borderBright,
    required this.accent,
    required this.accentSecondary,
    required this.accentTertiary,
    required this.accentSuccess,
    required this.accentDanger,
    required this.foreground,
    required this.foregroundMuted,
  });

  // 1. Canonical LCARS 24th Century Console
  static const lcars = ChronosTokens(
    name: 'LCARS Federation',
    background: Color(0xFF000000),
    surface: Color(0xFF11111B),
    surfaceVariant: Color(0xFF1E1E2E),
    borderMuted: Color(0xFF313244),
    borderBright: Color(0xFFFF9C00),
    accent: Color(0xFFFF9C00), // Okuda Amber
    accentSecondary: Color(0xFF9999FF), // LCARS Lilac
    accentTertiary: Color(0xFFFF6644), // Tactical Ochre
    accentSuccess: Color(0xFF44CC88), // Bio Green
    accentDanger: Color(0xFFFF3344), // Red Alert
    foreground: Color(0xFFFFFFFF),
    foregroundMuted: Color(0xFFA6ADC8),
  );

  // 2. Tokyo Night (Cyberpunk Neo-Noir)
  static const tokyoNight = ChronosTokens(
    name: 'Tokyo Night',
    background: Color(0xFF1A1B26),
    surface: Color(0xFF24283B),
    surfaceVariant: Color(0xFF2F354F),
    borderMuted: Color(0xFF414868),
    borderBright: Color(0xFF7AA2F7),
    accent: Color(0xFF7AA2F7), // Neon Blue
    accentSecondary: Color(0xFFBB9AF7), // Cyber Purple
    accentTertiary: Color(0xFF7DCFFF), // Signal Cyan
    accentSuccess: Color(0xFF9ECE6A), // Lime Green
    accentDanger: Color(0xFFF7768E), // Neon Coral
    foreground: Color(0xFFC0CAF5),
    foregroundMuted: Color(0xFF565F89),
  );

  // 3. Catppuccin Mocha (Minimalist Warm Pastel)
  static const catppuccinMocha = ChronosTokens(
    name: 'Catppuccin Mocha',
    background: Color(0xFF1E1E2E), // Base
    surface: Color(0xFF181825), // Mantle
    surfaceVariant: Color(0xFF313244), // Surface 0
    borderMuted: Color(0xFF45475A), // Surface 1
    borderBright: Color(0xFFCBA6F7), // Mauve
    accent: Color(0xFFCBA6F7), // Mauve
    accentSecondary: Color(0xFFFAB387), // Peach
    accentTertiary: Color(0xFF89B4FA), // Blue
    accentSuccess: Color(0xFFA6E3A1), // Green
    accentDanger: Color(0xFFF38BA8), // Red
    foreground: Color(0xFFCDD6F4), // Text
    foregroundMuted: Color(0xFF6C7086), // Overlay 0
  );

  // 4. Solarized Tactical (Scientific Instrument Precision)
  static const solarizedDark = ChronosTokens(
    name: 'Solarized Dark',
    background: Color(0xFF002B36),
    surface: Color(0xFF073642),
    surfaceVariant: Color(0xFF0E4351),
    borderMuted: Color(0xFF586E75),
    borderBright: Color(0xFF268BD2),
    accent: Color(0xFF2AA198), // Cyan
    accentSecondary: Color(0xFFB58900), // Ochre
    accentTertiary: Color(0xFF268BD2), // Blue
    accentSuccess: Color(0xFF859900), // Green
    accentDanger: Color(0xFFDC322F), // Red
    foreground: Color(0xFF839496),
    foregroundMuted: Color(0xFF586E75),
  );

  // 5. Phosphor 84 (Vintage CRT Monospace)
  static const phosphor84 = ChronosTokens(
    name: 'Phosphor 84',
    background: Color(0xFF080D08),
    surface: Color(0xFF101B10),
    surfaceVariant: Color(0xFF182B18),
    borderMuted: Color(0xFF234423),
    borderBright: Color(0xFF33FF33),
    accent: Color(0xFF33FF33), // Matrix Green
    accentSecondary: Color(0xFFFFB000), // Amber Beam
    accentTertiary: Color(0xFF33FFFF), // Cyan Beam
    accentSuccess: Color(0xFF33FF33), // Green
    accentDanger: Color(0xFFFF3333), // CRT Red
    foreground: Color(0xFF33FF33),
    foregroundMuted: Color(0xFF1B8A1B),
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ChronosTokens &&
        other.name == name &&
        other.background == background &&
        other.surface == surface &&
        other.surfaceVariant == surfaceVariant &&
        other.borderMuted == borderMuted &&
        other.borderBright == borderBright &&
        other.accent == accent &&
        other.accentSecondary == accentSecondary &&
        other.accentTertiary == accentTertiary &&
        other.accentSuccess == accentSuccess &&
        other.accentDanger == accentDanger &&
        other.foreground == foreground &&
        other.foregroundMuted == foregroundMuted;
  }

  @override
  int get hashCode => Object.hash(
    name,
    background,
    surface,
    surfaceVariant,
    borderMuted,
    borderBright,
    accent,
    accentSecondary,
    accentTertiary,
    accentSuccess,
    accentDanger,
    foreground,
    foregroundMuted,
  );
}

/// Built-in color palette presets for [ChronosTokens].
enum ChronosTheme {
  lcars,
  tokyoNight,
  catppuccin,
  solarized,
  phosphor84;

  ChronosTokens get tokens => switch (this) {
    ChronosTheme.lcars => ChronosTokens.lcars,
    ChronosTheme.tokyoNight => ChronosTokens.tokyoNight,
    ChronosTheme.catppuccin => ChronosTokens.catppuccinMocha,
    ChronosTheme.solarized => ChronosTokens.solarizedDark,
    ChronosTheme.phosphor84 => ChronosTokens.phosphor84,
  };
}
