import 'package:projected/projected.dart';
import '../tokens/m3_color_scheme.dart';

class M3ProjectionMatrix
    implements ProjectionMatrix<M3ColorScheme, InteractionPhase> {
  final Map<InteractionPhase, SurfaceProjection> _cache;

  M3ProjectionMatrix._(this._cache);

  factory M3ProjectionMatrix.compute(
    M3ColorScheme tokens,
    Projector<M3ColorScheme, InteractionPhase> baseProjector,
  ) {
    return M3ProjectionMatrix._({
      for (final phase in InteractionPhase.values)
        phase: baseProjector(tokens, phase),
    });
  }

  @override
  SurfaceProjection project(M3ColorScheme tokens, InteractionPhase state) {
    return _cache[state]!;
  }
}
