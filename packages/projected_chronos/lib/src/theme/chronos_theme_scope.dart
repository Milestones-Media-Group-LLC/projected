import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/chronos_tokens.dart';

/// Provides [ChronosTokens] to descendant Chronos widgets via [ProjectedTheme].
class ChronosThemeScope extends StatelessWidget {
  final ChronosTokens tokens;
  final Widget child;

  const ChronosThemeScope({
    super.key,
    required this.tokens,
    required this.child,
  });

  ChronosThemeScope.preset({
    super.key,
    required ChronosTheme theme,
    required this.child,
  }) : tokens = theme.tokens;

  static ChronosTokens? maybeOf(BuildContext context) {
    return ProjectedTheme.maybeOf<ChronosTokens>(context);
  }

  static ChronosTokens of(BuildContext context) {
    return ProjectedTheme.of<ChronosTokens>(
      context,
      fallback: ChronosTokens.lcars,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ProjectedTheme<ChronosTokens>(tokens: tokens, child: child);
  }
}
