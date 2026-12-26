import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../projectors/chronos_badge_projector.dart';
import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';

/// Compact status and telemetry readout badge projected from [ChronosTokens].
class ChronosBadge extends StatelessWidget {
  static final ProjectionMatrixCache _cache = ProjectionMatrixCache();

  static int get cacheLength => _cache.length;
  static int get cacheHits => _cache.hits;
  static int get cacheMisses => _cache.misses;
  static void clearCache() => _cache.clear();

  final String label;
  final ChronosBadgeTone tone;
  final Widget? leading;
  final bool showIndicatorDot;
  final ChronosTokens? tokens;
  final String? semanticLabel;

  const ChronosBadge({
    super.key,
    required this.label,
    this.tone = ChronosBadgeTone.neutral,
    this.leading,
    this.showIndicatorDot = false,
    this.tokens,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        tokens ?? ChronosThemeScope.of(context);
    final CachedProjectionMatrix<ChronosTokens, ChronosBadgeTone> matrix =
        CachedProjectionMatrix.resolve<ChronosTokens, ChronosBadgeTone>(
          cache: _cache,
          tokens: effectiveTokens,
          projector: projectChronosBadge,
          states: ChronosBadgeTone.values,
        );
    final SurfaceProjection projection = matrix.project(effectiveTokens, tone);

    return Semantics(
      container: true,
      label: semanticLabel ?? label,
      excludeSemantics: semanticLabel != null,
      child: ProjectedSurface(
        projection: projection,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (leading != null) ...<Widget>[
              IconTheme(
                data: IconThemeData(color: projection.contentColor, size: 12),
                child: leading!,
              ),
              const SizedBox(width: 5),
            ] else if (showIndicatorDot) ...<Widget>[
              DecoratedBox(
                decoration: BoxDecoration(
                  color: projection.contentColor,
                  shape: BoxShape.circle,
                ),
                child: const SizedBox(width: 6, height: 6),
              ),
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: projection.textStyle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
