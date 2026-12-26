import 'dart:collection';

import '../contracts/projected_state_interface.dart';
import '../contracts/projection_matrix.dart';
import '../projections/projector.dart';
import '../projections/surface_projection.dart';

/// Precomputed [ProjectionMatrix] that memoizes [SurfaceProjection] values
/// across a finite set of states for O(1) lookup at build time.
class CachedProjectionMatrix<TTokens, TState extends ProjectedStateInterface>
    implements ProjectionMatrix<TTokens, TState> {
  final TTokens _tokens;
  final Projector<TTokens, TState> _projector;
  final Map<TState, SurfaceProjection> _projections;
  final Iterable<TState> _states;

  CachedProjectionMatrix._(
    this._tokens,
    this._projector,
    this._projections,
    this._states,
  );

  factory CachedProjectionMatrix.compute({
    required TTokens tokens,
    required Projector<TTokens, TState> projector,
    required Iterable<TState> states,
  }) {
    final Map<TState, SurfaceProjection> precomputed =
        <TState, SurfaceProjection>{
          for (final TState state in states) state: projector(tokens, state),
        };
    return CachedProjectionMatrix<TTokens, TState>._(
      tokens,
      projector,
      precomputed,
      states,
    );
  }

  static CachedProjectionMatrix<TTokens, TState>
  resolve<TTokens, TState extends ProjectedStateInterface>({
    required TTokens tokens,
    required Projector<TTokens, TState> projector,
    required Iterable<TState> states,
    Object? variantKey,
    Projector<TTokens, TState> Function()? projectorBuilder,
    ProjectionMatrixCache? cache,
  }) {
    return (cache ?? ProjectionMatrixCache.shared).resolve<TTokens, TState>(
      tokens: tokens,
      projector: projector,
      states: states,
      variantKey: variantKey,
      projectorBuilder: projectorBuilder,
    );
  }

  void _ensureStates(Iterable<TState> states) {
    if (identical(states, _states)) return;
    for (final TState state in states) {
      _projections.putIfAbsent(state, () => _projector(_tokens, state));
    }
  }

  @override
  SurfaceProjection project(TTokens tokens, TState state) {
    if (identical(tokens, _tokens) || tokens == _tokens) {
      return _projections[state] ??= _projector(tokens, state);
    }
    return _projector(tokens, state);
  }
}

/// Shared LRU/identity cache of [CachedProjectionMatrix] instances keyed by
/// tokens, projector identity, and optional platform variant.
class ProjectionMatrixCache {
  static final ProjectionMatrixCache shared = ProjectionMatrixCache();

  final int maxEntries;
  final LinkedHashMap<_ProjectionMatrixCacheKey, Object> _entries =
      LinkedHashMap<_ProjectionMatrixCacheKey, Object>();
  int _hits = 0;
  int _misses = 0;

  ProjectionMatrixCache({this.maxEntries = 128}) : assert(maxEntries > 0);

  int get length => _entries.length;
  int get hits => _hits;
  int get misses => _misses;

  void clear() {
    _entries.clear();
    _hits = 0;
    _misses = 0;
  }

  CachedProjectionMatrix<TTokens, TState>
  resolve<TTokens, TState extends ProjectedStateInterface>({
    required TTokens tokens,
    required Projector<TTokens, TState> projector,
    required Iterable<TState> states,
    Object? variantKey,
    Projector<TTokens, TState> Function()? projectorBuilder,
  }) {
    final _ProjectionMatrixCacheKey key = _ProjectionMatrixCacheKey(
      tokensType: TTokens,
      stateType: TState,
      tokens: tokens,
      projector: projector,
      variantKey: variantKey,
    );

    final Object? existing = _entries.remove(key);
    if (existing != null) {
      _entries[key] = existing;
      _hits++;
      final CachedProjectionMatrix<TTokens, TState> matrix =
          existing as CachedProjectionMatrix<TTokens, TState>;
      matrix._ensureStates(states);
      return matrix;
    }

    _misses++;
    final Projector<TTokens, TState> activeProjector = projectorBuilder != null
        ? projectorBuilder()
        : projector;
    final CachedProjectionMatrix<TTokens, TState> created =
        CachedProjectionMatrix<TTokens, TState>.compute(
          tokens: tokens,
          projector: activeProjector,
          states: states,
        );

    if (_entries.length >= maxEntries) {
      _entries.remove(_entries.keys.first);
    }
    _entries[key] = created;
    return created;
  }
}

class _ProjectionMatrixCacheKey {
  final Type tokensType;
  final Type stateType;
  final Object? tokens;
  final Object projector;
  final Object? variantKey;

  const _ProjectionMatrixCacheKey({
    required this.tokensType,
    required this.stateType,
    required this.tokens,
    required this.projector,
    required this.variantKey,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is _ProjectionMatrixCacheKey &&
        other.tokensType == tokensType &&
        other.stateType == stateType &&
        other.tokens == tokens &&
        other.projector == projector &&
        other.variantKey == variantKey;
  }

  @override
  int get hashCode =>
      Object.hash(tokensType, stateType, tokens, projector, variantKey);
}
