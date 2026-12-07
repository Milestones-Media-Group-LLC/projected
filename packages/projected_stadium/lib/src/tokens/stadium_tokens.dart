import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Lighting and operational presets tailored for athletic environments in RIVET
/// and DNA OS.
enum StadiumPreset {
  /// High-contrast dark-stadium backdrop (`RIVET` WCAG AA sideline night mode).
  nightStadium,

  /// High-glare daylight-sideline palette with reinforced 2.0px borders.
  sunlightSideline,

  /// Low-glare tactical chalkboard slate (`DNA OS` turf-emerald film room).
  filmRoom,

  /// Dense neutral graphite palette for indoor press-box workstations.
  pressBox,
}

/// Design tokens driving [stadiumThemePack] and stadium HUD components.
@immutable
final class StadiumTokens {
  final String name;
  final StadiumPreset preset;
  final Color canvas;
  final Color surface;
  final Color surfaceElevated;
  final Color surfacePressed;
  final Color borderSubtle;
  final Color borderStrong;
  final double borderWidth;
  final double radius;
  final Color foreground;
  final Color foregroundMuted;
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color info;
  final Color success;
  final Color warning;
  final Color danger;
  final Color offense;
  final Color onOffense;
  final Color defense;
  final Color onDefense;
  final Color kicking;
  final Color onKicking;
  final Color returnUnit;
  final Color onReturnUnit;

  const StadiumTokens({
    required this.name,
    required this.preset,
    required this.canvas,
    required this.surface,
    required this.surfaceElevated,
    required this.surfacePressed,
    required this.borderSubtle,
    required this.borderStrong,
    this.borderWidth = 1.5,
    this.radius = 8.0,
    required this.foreground,
    required this.foregroundMuted,
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.info,
    required this.success,
    required this.warning,
    required this.danger,
    required this.offense,
    required this.onOffense,
    required this.defense,
    required this.onDefense,
    required this.kicking,
    required this.onKicking,
    required this.returnUnit,
    required this.onReturnUnit,
  });

  /// Canonical RIVET WCAG AA dark-stadium sideline palette.
  static const StadiumTokens nightStadium = StadiumTokens(
    name: 'Night Stadium',
    preset: StadiumPreset.nightStadium,
    canvas: Color(0xFF070A0F),
    surface: Color(0xFF090D13),
    surfaceElevated: Color(0xFF101622),
    surfacePressed: Color(0xFF162032),
    borderSubtle: Color(0xFF1E293B),
    borderStrong: Color(0xFF334155),
    borderWidth: 1.5,
    radius: 8.0,
    foreground: Color(0xFFF8FAFC),
    foregroundMuted: Color(0xFFCBD5E1),
    primary: Color(0xFF1D4ED8),
    onPrimary: Color(0xFFF8FAFC),
    secondary: Color(0xFF60A5FA),
    onSecondary: Color(0xFF070A0F),
    info: Color(0xFF60A5FA),
    success: Color(0xFF6EE7B7),
    warning: Color(0xFFFCD34D),
    danger: Color(0xFFEF4444),
    offense: Color(0xFF1D4ED8),
    onOffense: Color(0xFFF8FAFC),
    defense: Color(0xFFDC2626),
    onDefense: Color(0xFFF8FAFC),
    kicking: Color(0xFF047857),
    onKicking: Color(0xFFF8FAFC),
    returnUnit: Color(0xFFB45309),
    onReturnUnit: Color(0xFFF8FAFC),
  );

  /// High-contrast outdoor daylight sideline palette (reinforced 2.0px strokes).
  static const StadiumTokens sunlightSideline = StadiumTokens(
    name: 'Sunlight Sideline',
    preset: StadiumPreset.sunlightSideline,
    canvas: Color(0xFFE2E8F0),
    surface: Color(0xFFF8FAFC),
    surfaceElevated: Color(0xFFFFFFFF),
    surfacePressed: Color(0xFFCBD5E1),
    borderSubtle: Color(0xFF64748B),
    borderStrong: Color(0xFF0F172A),
    borderWidth: 2.0,
    radius: 8.0,
    foreground: Color(0xFF020617),
    foregroundMuted: Color(0xFF334155),
    primary: Color(0xFF1E3A8A),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF0369A1),
    onSecondary: Color(0xFFFFFFFF),
    info: Color(0xFF0369A1),
    success: Color(0xFF047857),
    warning: Color(0xFFB45309),
    danger: Color(0xFFB91C1C),
    offense: Color(0xFF1E40AF),
    onOffense: Color(0xFFFFFFFF),
    defense: Color(0xFFB91C1C),
    onDefense: Color(0xFFFFFFFF),
    kicking: Color(0xFF047857),
    onKicking: Color(0xFFFFFFFF),
    returnUnit: Color(0xFFB45309),
    onReturnUnit: Color(0xFFFFFFFF),
  );

  /// DNA OS dark turf-emerald chalkboard & film-review room palette.
  static const StadiumTokens filmRoom = StadiumTokens(
    name: 'Film Room',
    preset: StadiumPreset.filmRoom,
    canvas: Color(0xFF050B0A),
    surface: Color(0xFF0B1412),
    surfaceElevated: Color(0xFF13211E),
    surfacePressed: Color(0xFF1C302C),
    borderSubtle: Color(0xFF1F3833),
    borderStrong: Color(0xFF34D399),
    borderWidth: 1.5,
    radius: 8.0,
    foreground: Color(0xFFF0FDF4),
    foregroundMuted: Color(0xFFA7F3D0),
    primary: Color(0xFF047857),
    onPrimary: Color(0xFFF8FAFC),
    secondary: Color(0xFF34D399),
    onSecondary: Color(0xFF052E16),
    info: Color(0xFF38BDF8),
    success: Color(0xFF34D399),
    warning: Color(0xFFFBBF24),
    danger: Color(0xFFEF4444),
    offense: Color(0xFF1D4ED8),
    onOffense: Color(0xFFF8FAFC),
    defense: Color(0xFFDC2626),
    onDefense: Color(0xFFF8FAFC),
    kicking: Color(0xFF047857),
    onKicking: Color(0xFFF8FAFC),
    returnUnit: Color(0xFFB45309),
    onReturnUnit: Color(0xFFF8FAFC),
  );

  /// High-density neutral broadcast-booth graphite palette.
  static const StadiumTokens pressBox = StadiumTokens(
    name: 'Press Box',
    preset: StadiumPreset.pressBox,
    canvas: Color(0xFF0B0C0E),
    surface: Color(0xFF14161A),
    surfaceElevated: Color(0xFF1D2128),
    surfacePressed: Color(0xFF282E38),
    borderSubtle: Color(0xFF2C333F),
    borderStrong: Color(0xFF4B5563),
    borderWidth: 1.0,
    radius: 6.0,
    foreground: Color(0xFFF3F4F6),
    foregroundMuted: Color(0xFF9CA3AF),
    primary: Color(0xFFBE123C),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF38BDF8),
    onSecondary: Color(0xFF082F49),
    info: Color(0xFF38BDF8),
    success: Color(0xFF4ADE80),
    warning: Color(0xFFFBBF24),
    danger: Color(0xFFEF4444),
    offense: Color(0xFF1D4ED8),
    onOffense: Color(0xFFF8FAFC),
    defense: Color(0xFFDC2626),
    onDefense: Color(0xFFF8FAFC),
    kicking: Color(0xFF047857),
    onKicking: Color(0xFFF8FAFC),
    returnUnit: Color(0xFFB45309),
    onReturnUnit: Color(0xFFF8FAFC),
  );

  /// Resolves the canonical [StadiumTokens] instance for [preset].
  static StadiumTokens fromPreset(StadiumPreset preset) {
    return switch (preset) {
      StadiumPreset.nightStadium => nightStadium,
      StadiumPreset.sunlightSideline => sunlightSideline,
      StadiumPreset.filmRoom => filmRoom,
      StadiumPreset.pressBox => pressBox,
    };
  }

  /// Computes a WCAG-contrasting foreground ([dark] or [light]) for [background].
  static Color contrastForegroundFor(
    Color background, {
    Color dark = const Color(0xFF070A0F),
    Color light = const Color(0xFFF8FAFC),
  }) {
    final double bgLum = background.computeLuminance();
    final double darkLum = dark.computeLuminance();
    final double lightLum = light.computeLuminance();
    final double darkRatio =
        (math.max(bgLum, darkLum) + 0.05) / (math.min(bgLum, darkLum) + 0.05);
    final double lightRatio =
        (math.max(bgLum, lightLum) + 0.05) / (math.min(bgLum, lightLum) + 0.05);
    return darkRatio >= lightRatio ? dark : light;
  }

  /// Applies school or club primary/secondary colors and derives WCAG-safe
  /// contrasting foreground tokens automatically.
  StadiumTokens withTeamColors({
    required Color primary,
    Color? secondary,
    String? name,
  }) {
    final Color effectiveSecondary = secondary ?? this.secondary;
    return copyWith(
      name: name ?? this.name,
      primary: primary,
      onPrimary: contrastForegroundFor(primary),
      secondary: effectiveSecondary,
      onSecondary: contrastForegroundFor(effectiveSecondary),
      borderStrong: primary,
    );
  }

  StadiumTokens copyWith({
    String? name,
    StadiumPreset? preset,
    Color? canvas,
    Color? surface,
    Color? surfaceElevated,
    Color? surfacePressed,
    Color? borderSubtle,
    Color? borderStrong,
    double? borderWidth,
    double? radius,
    Color? foreground,
    Color? foregroundMuted,
    Color? primary,
    Color? onPrimary,
    Color? secondary,
    Color? onSecondary,
    Color? info,
    Color? success,
    Color? warning,
    Color? danger,
    Color? offense,
    Color? onOffense,
    Color? defense,
    Color? onDefense,
    Color? kicking,
    Color? onKicking,
    Color? returnUnit,
    Color? onReturnUnit,
  }) {
    return StadiumTokens(
      name: name ?? this.name,
      preset: preset ?? this.preset,
      canvas: canvas ?? this.canvas,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      surfacePressed: surfacePressed ?? this.surfacePressed,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      borderStrong: borderStrong ?? this.borderStrong,
      borderWidth: borderWidth ?? this.borderWidth,
      radius: radius ?? this.radius,
      foreground: foreground ?? this.foreground,
      foregroundMuted: foregroundMuted ?? this.foregroundMuted,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      info: info ?? this.info,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
      offense: offense ?? this.offense,
      onOffense: onOffense ?? this.onOffense,
      defense: defense ?? this.defense,
      onDefense: onDefense ?? this.onDefense,
      kicking: kicking ?? this.kicking,
      onKicking: onKicking ?? this.onKicking,
      returnUnit: returnUnit ?? this.returnUnit,
      onReturnUnit: onReturnUnit ?? this.onReturnUnit,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StadiumTokens &&
        other.name == name &&
        other.preset == preset &&
        other.canvas == canvas &&
        other.surface == surface &&
        other.surfaceElevated == surfaceElevated &&
        other.surfacePressed == surfacePressed &&
        other.borderSubtle == borderSubtle &&
        other.borderStrong == borderStrong &&
        other.borderWidth == borderWidth &&
        other.radius == radius &&
        other.foreground == foreground &&
        other.foregroundMuted == foregroundMuted &&
        other.primary == primary &&
        other.onPrimary == onPrimary &&
        other.secondary == secondary &&
        other.onSecondary == onSecondary &&
        other.info == info &&
        other.success == success &&
        other.warning == warning &&
        other.danger == danger &&
        other.offense == offense &&
        other.onOffense == onOffense &&
        other.defense == defense &&
        other.onDefense == onDefense &&
        other.kicking == kicking &&
        other.onKicking == onKicking &&
        other.returnUnit == returnUnit &&
        other.onReturnUnit == onReturnUnit;
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
    name,
    preset,
    canvas,
    surface,
    surfaceElevated,
    surfacePressed,
    borderSubtle,
    borderStrong,
    borderWidth,
    radius,
    foreground,
    foregroundMuted,
    primary,
    onPrimary,
    secondary,
    onSecondary,
    info,
    success,
    warning,
    danger,
    offense,
    onOffense,
    defense,
    onDefense,
    kicking,
    onKicking,
    returnUnit,
    onReturnUnit,
  ]);
}
