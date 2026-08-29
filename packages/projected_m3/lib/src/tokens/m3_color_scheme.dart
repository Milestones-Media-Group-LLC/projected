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
}
