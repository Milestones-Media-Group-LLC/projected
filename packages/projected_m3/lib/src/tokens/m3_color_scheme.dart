import 'package:flutter/widgets.dart';

@immutable
class M3ColorScheme {
  final Color primary;
  final Color onPrimary;
  final Color secondaryContainer;
  final Color onSecondaryContainer;
  final Color outline;
  final Color surface;
  final Color onSurface;
  final Color surfaceContainerHighest;
  final Color onSurfaceVariant;
  final Color primaryContainer;
  final Color onPrimaryContainer;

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
