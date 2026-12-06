import 'package:flutter/widgets.dart';

@immutable
class CupertinoTokens {
  final Color primary;
  final Color onPrimary;
  final Color background;
  final Color onBackground;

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
