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

  const M3ColorScheme({
    required this.primary,
    required this.onPrimary,
    required this.secondaryContainer,
    required this.onSecondaryContainer,
    required this.outline,
    required this.surface,
    required this.onSurface,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is M3ColorScheme &&
          runtimeType == other.runtimeType &&
          primary == other.primary &&
          onPrimary == other.onPrimary &&
          secondaryContainer == other.secondaryContainer &&
          onSecondaryContainer == other.onSecondaryContainer &&
          outline == other.outline &&
          surface == other.surface &&
          onSurface == other.onSurface;

  @override
  int get hashCode => Object.hash(
        primary,
        onPrimary,
        secondaryContainer,
        onSecondaryContainer,
        outline,
        surface,
        onSurface,
      );
}
