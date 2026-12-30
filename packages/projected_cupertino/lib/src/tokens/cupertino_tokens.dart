import 'package:flutter/widgets.dart';

/// Semantic color tokens used to project Cupertino surfaces and controls.
@immutable
class CupertinoTokens {
  /// Primary accent color for active controls and prominent actions.
  final Color primary;

  /// Foreground color drawn on top of [primary] surfaces.
  final Color onPrimary;

  /// Base surface color for scaffolds, cards, and tracks.
  final Color background;

  /// Foreground color drawn on top of [background] surfaces.
  final Color onBackground;

  /// Creates an immutable set of Cupertino semantic color tokens.
  const CupertinoTokens({
    required this.primary,
    required this.onPrimary,
    required this.background,
    required this.onBackground,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CupertinoTokens &&
        other.primary == primary &&
        other.onPrimary == onPrimary &&
        other.background == background &&
        other.onBackground == onBackground;
  }

  @override
  int get hashCode => Object.hash(primary, onPrimary, background, onBackground);
}
