import 'package:projected/projected.dart';

import '../tokens/m3_color_scheme.dart';

class M3ProjectionMatrix
    implements ProjectionMatrix<M3ColorScheme, InteractionPhase> {
  static final ProjectionMatrixCache _cache = ProjectionMatrixCache();

  static int get cacheLength => _cache.length;
  static int get cacheHits => _cache.hits;
  static int get cacheMisses => _cache.misses;

  static void clearCache() => _cache.clear();

  final CachedProjectionMatrix<M3ColorScheme, InteractionPhase> _matrix;

  M3ProjectionMatrix._(this._matrix);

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
