import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';

/// Cached lookup matrix of Cupertino [SurfaceProjection] values across
/// [InteractionPhase] states.
class CupertinoProjectionMatrix
    implements ProjectionMatrix<CupertinoTokens, InteractionPhase> {
  static final ProjectionMatrixCache _cache = ProjectionMatrixCache();

  /// Number of projection matrices currently stored in the shared cache.
  static int get cacheLength => _cache.length;

  /// Number of cache hits recorded across [compute] calls.
  static int get cacheHits => _cache.hits;

  /// Number of cache misses recorded across [compute] calls.
  static int get cacheMisses => _cache.misses;

  /// Evicts all entries from the shared projection matrix cache.
  static void clearCache() => _cache.clear();

  final CachedProjectionMatrix<CupertinoTokens, InteractionPhase> _matrix;

  CupertinoProjectionMatrix._(this._matrix);

  /// Computes or retrieves a cached matrix for [tokens] and [baseProjector].
  ///
  /// When [platformTarget] is provided, the projector is adapted for that
  /// platform before populating the cache entry.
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
