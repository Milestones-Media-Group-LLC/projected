import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/chronos_tokens.dart';

/// Semantic visual tones supported by [ChronosBadge] and [projectChronosBadge].
enum ChronosBadgeTone implements ProjectedStateInterface {
  neutral('neutral'),
  accent('accent'),
  info('info'),
  success('success'),
  warning('warning'),
  danger('danger');

  @override
  final String stateName;

  @override
  bool get isInteractive => false;

  const ChronosBadgeTone(this.stateName);
}

/// Projects a [SurfaceProjection] for a [ChronosBadge] in the given [tone].
SurfaceProjection projectChronosBadge(
  ChronosTokens tokens,
  ChronosBadgeTone tone,
) {
  final Color toneColor = switch (tone) {
    ChronosBadgeTone.neutral => tokens.foregroundMuted,
    ChronosBadgeTone.accent => tokens.accent,
    ChronosBadgeTone.info => tokens.accentTertiary,
    ChronosBadgeTone.success => tokens.accentSuccess,
    ChronosBadgeTone.warning => tokens.accentSecondary,
    ChronosBadgeTone.danger => tokens.accentDanger,
  };

  final Color backgroundColor = Color.alphaBlend(
    toneColor.withAlpha((255 * 0.16).round()),
    tokens.surface,
  );

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(4.0),
      border: Border.all(color: toneColor, width: 1.0),
    ),
    contentColor: toneColor,
    textStyle: TextStyle(
      color: toneColor,
      fontFamily: 'monospace',
      fontWeight: FontWeight.w700,
      fontSize: 11.0,
      letterSpacing: 0.6,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 3.0),
  );
}
