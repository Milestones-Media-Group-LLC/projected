import 'package:projected/projected.dart';

import '../tokens/chronos_tokens.dart';

/// Cached [ProjectionMatrix] specialized for [ChronosTokens] and
/// [InteractionPhase].
class ChronosProjectionMatrix
    implements ProjectionMatrix<ChronosTokens, InteractionPhase> {
  static final ProjectionMatrixCache _cache = ProjectionMatrixCache();

  static int get cacheLength => _cache.length;
  static int get cacheHits => _cache.hits;
  static int get cacheMisses => _cache.misses;

  static void clearCache() => _cache.clear();

  final CachedProjectionMatrix<ChronosTokens, InteractionPhase> _matrix;

  ChronosProjectionMatrix._(this._matrix);

  factory ChronosProjectionMatrix.compute(
    ChronosTokens tokens,
    Projector<ChronosTokens, InteractionPhase> baseProjector, {
    PlatformTarget? platformTarget,
  }) {
    final CachedProjectionMatrix<ChronosTokens, InteractionPhase> resolved =
        _cache.resolve<ChronosTokens, InteractionPhase>(
          tokens: tokens,
          projector: baseProjector,
          states: InteractionPhase.values,
          variantKey: platformTarget,
          projectorBuilder: platformTarget == null
              ? null
              : () => baseProjector.forPlatform(platformTarget),
        );
    return ChronosProjectionMatrix._(resolved);
  }

  @override
  SurfaceProjection project(ChronosTokens tokens, InteractionPhase state) {
    return _matrix.project(tokens, state);
  }
}
