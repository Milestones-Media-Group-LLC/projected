import 'package:flutter/widgets.dart';

/// Immutable Material 3 color token set consumed by `projected_m3` projectors.
@immutable
class M3ColorScheme {
  /// Primary brand color for high-emphasis controls and indicators.
  final Color primary;

  /// Foreground color drawn on top of [primary] surfaces.
  final Color onPrimary;

  /// Container fill color for tonal controls and selected segments.
  final Color secondaryContainer;

  /// Foreground color drawn on top of [secondaryContainer] surfaces.
  final Color onSecondaryContainer;

  /// Border and stroke color for outlined controls and tracks.
  final Color outline;

  /// Default base surface color for elevated controls, dialogs, and inputs.
  final Color surface;

  /// Foreground color drawn on top of [surface] backgrounds.
  final Color onSurface;

  /// Highest-emphasis neutral container fill for tracks, sheets, and cards.
  final Color surfaceContainerHighest;

  /// Lower-emphasis foreground color for secondary icons and labels.
  final Color onSurfaceVariant;

  /// Soft container fill derived from [primary] for selected states.
  final Color primaryContainer;

  /// Foreground color drawn on top of [primaryContainer] surfaces.
  final Color onPrimaryContainer;

  /// Creates an immutable Material 3 color token scheme.
  const M3ColorScheme({
    required this.primary,
    required this.onPrimary,
    required this.secondaryContainer,
    required this.onSecondaryContainer,
    required this.outline,
    required this.surface,
    required this.onSurface,
    this.surfaceContainerHighest = const Color(0xFFE7E0EC),
    this.onSurfaceVariant = const Color(0xFF49454F),
    this.primaryContainer = const Color(0xFFEADDFF),
    this.onPrimaryContainer = const Color(0xFF21005D),
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is M3ColorScheme &&
        other.primary == primary &&
        other.onPrimary == onPrimary &&
        other.secondaryContainer == secondaryContainer &&
        other.onSecondaryContainer == onSecondaryContainer &&
        other.outline == outline &&
        other.surface == surface &&
        other.onSurface == onSurface &&
        other.surfaceContainerHighest == surfaceContainerHighest &&
        other.onSurfaceVariant == onSurfaceVariant &&
        other.primaryContainer == primaryContainer &&
        other.onPrimaryContainer == onPrimaryContainer;
  }

  @override
  int get hashCode => Object.hash(
    primary,
    onPrimary,
    secondaryContainer,
    onSecondaryContainer,
    outline,
    surface,
    onSurface,
    surfaceContainerHighest,
    onSurfaceVariant,
    primaryContainer,
    onPrimaryContainer,
  );
}
