import 'package:flutter/foundation.dart';
import 'package:projected/projected.dart';

import '../tokens/m3_color_scheme.dart';

class M3ProjectionMatrix
    implements ProjectionMatrix<M3ColorScheme, InteractionPhase> {
  static const int _maxCacheEntries = 128;
  static final Map<
    (M3ColorScheme, Projector<M3ColorScheme, InteractionPhase>),
    M3ProjectionMatrix
  >
  _memo =
      <
        (M3ColorScheme, Projector<M3ColorScheme, InteractionPhase>),
        M3ProjectionMatrix
      >{};

  final Map<InteractionPhase, SurfaceProjection> _cache;

  M3ProjectionMatrix._(this._cache);

  factory M3ProjectionMatrix.compute(
    M3ColorScheme tokens,
    Projector<M3ColorScheme, InteractionPhase> baseProjector,
  ) {
    final key = (tokens, baseProjector);
    final existing = _memo[key];
    if (existing != null) {
      return existing;
    }

    final matrix = M3ProjectionMatrix._({
      for (final phase in InteractionPhase.values)
        phase: baseProjector(tokens, phase),
    });

    if (_memo.length >= _maxCacheEntries) {
      _memo.remove(_memo.keys.first);
    }
    _memo[key] = matrix;
    return matrix;
  }

  @visibleForTesting
  static void clearCache() => _memo.clear();

  @override
  SurfaceProjection project(M3ColorScheme tokens, InteractionPhase state) {
    return _cache[state]!;
  }
}
