import 'package:projected/projected.dart';

import '../tokens/m3_color_scheme.dart';

/// Cached lookup matrix of Material 3 [SurfaceProjection] values across
/// [InteractionPhase] states.
class M3ProjectionMatrix
    implements ProjectionMatrix<M3ColorScheme, InteractionPhase> {
  static final ProjectionMatrixCache _cache = ProjectionMatrixCache();

  /// Number of projection matrices currently stored in the shared cache.
  static int get cacheLength => _cache.length;

  /// Number of cache hits recorded across [compute] calls.
  static int get cacheHits => _cache.hits;

  /// Number of cache misses recorded across [compute] calls.
  static int get cacheMisses => _cache.misses;

  /// Evicts all entries from the shared projection matrix cache.
  static void clearCache() => _cache.clear();

  final CachedProjectionMatrix<M3ColorScheme, InteractionPhase> _matrix;

  M3ProjectionMatrix._(this._matrix);

  /// Computes or retrieves a cached matrix for [tokens] and [baseProjector].
  ///
  /// When [platformTarget] is provided, the projector is adapted for that
  /// platform before populating the cache entry.
  factory M3ProjectionMatrix.compute(
    M3ColorScheme tokens,
    Projector<M3ColorScheme, InteractionPhase> baseProjector, {
    PlatformTarget? platformTarget,
  }) {
    final CachedProjectionMatrix<M3ColorScheme, InteractionPhase> resolved =
        _cache.resolve<M3ColorScheme, InteractionPhase>(
          tokens: tokens,
          projector: baseProjector,
          states: InteractionPhase.values,
          variantKey: platformTarget,
          projectorBuilder: platformTarget == null
              ? null
              : () => baseProjector.forPlatform(platformTarget),
        );
    return M3ProjectionMatrix._(resolved);
  }

  @override
  SurfaceProjection project(M3ColorScheme tokens, InteractionPhase state) {
    return _matrix.project(tokens, state);
  }
}
