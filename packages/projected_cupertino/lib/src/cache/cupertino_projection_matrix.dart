import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';

class CupertinoProjectionMatrix
    implements ProjectionMatrix<CupertinoTokens, InteractionPhase> {
  static final ProjectionMatrixCache _cache = ProjectionMatrixCache();

  static int get cacheLength => _cache.length;
  static int get cacheHits => _cache.hits;
  static int get cacheMisses => _cache.misses;

  static void clearCache() => _cache.clear();

  final CachedProjectionMatrix<CupertinoTokens, InteractionPhase> _matrix;

  CupertinoProjectionMatrix._(this._matrix);

  factory CupertinoProjectionMatrix.compute(
    CupertinoTokens tokens,
    Projector<CupertinoTokens, InteractionPhase> baseProjector, {
    PlatformTarget? platformTarget,
  }) {
    final CachedProjectionMatrix<CupertinoTokens, InteractionPhase> resolved =
        _cache.resolve<CupertinoTokens, InteractionPhase>(
          tokens: tokens,
          projector: baseProjector,
          states: InteractionPhase.values,
          variantKey: platformTarget,
          projectorBuilder: platformTarget == null
              ? null
              : () => baseProjector.forPlatform(platformTarget),
        );
    return CupertinoProjectionMatrix._(resolved);
  }

  @override
  SurfaceProjection project(CupertinoTokens tokens, InteractionPhase state) {
    return _matrix.project(tokens, state);
  }
}
