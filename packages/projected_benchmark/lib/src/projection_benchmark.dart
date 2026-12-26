import 'package:projected/projected.dart';

import 'benchmark_report.dart';
import 'benchmark_result.dart';

/// Benchmarks [ProjectionMatrixCache], [CachedProjectionMatrix], and
/// [ComposedProjector] fluent pipelines against uncached evaluation.
abstract final class ProjectionBenchmarkSuite {
  /// Runs projection-layer microbenchmarks for any [tokens] and [projector].
  ///
  /// Consumers can pass their own token model and projector function to verify
  /// O(1) cache speedup, cold compute cost, and modifier pipeline caching.
  static BenchmarkReport run<TTokens>({
    required TTokens tokens,
    required Projector<TTokens, InteractionPhase> projector,
    String label = 'projector',
    BenchmarkConfig config = const BenchmarkConfig(),
  }) {
    final BenchmarkEntry raw = _measureUncached(
      tokens: tokens,
      projector: projector,
      label: label,
      config: config,
    );
    final BenchmarkEntry cold = _measureColdCompute(
      tokens: tokens,
      projector: projector,
      label: label,
      config: config,
    );
    final BenchmarkEntry hot = _measureCachedLookup(
      tokens: tokens,
      projector: projector,
      label: label,
      rawMeanUs: raw.metrics.meanUs,
      config: config,
    );
    final BenchmarkEntry composed = _measureComposedPipeline(
      tokens: tokens,
      projector: projector,
      label: label,
      config: config,
    );

    return BenchmarkReport(
      title: 'Projection Microbenchmarks ($label)',
      entries: <BenchmarkEntry>[raw, cold, hot, composed],
      metadata: <String, Object?>{
        'lookupsPerSample': config.lookupsPerSample,
        'measuredSamples': config.measuredSamples,
      },
    );
  }

  static BenchmarkEntry _measureUncached<TTokens>({
    required TTokens tokens,
    required Projector<TTokens, InteractionPhase> projector,
    required String label,
    required BenchmarkConfig config,
  }) {
    const List<InteractionPhase> phases = InteractionPhase.values;
    SurfaceProjection? sink;
    final BenchmarkMetrics metrics = measureSync(
      () {
        for (int i = 0; i < config.lookupsPerSample; i++) {
          sink = projector(tokens, phases[i % phases.length]);
        }
      },
      warmupSamples: config.warmupSamples,
      measuredSamples: config.measuredSamples,
      operationsPerSample: config.lookupsPerSample,
    );
    return BenchmarkEntry(
      id: '$label.uncached_eval',
      suite: 'projection',
      description: 'Direct uncached projector evaluation across phases',
      metrics: metrics,
      metadata: <String, Object?>{'sinkPresent': sink != null},
    );
  }

  static BenchmarkEntry _measureColdCompute<TTokens>({
    required TTokens tokens,
    required Projector<TTokens, InteractionPhase> projector,
    required String label,
    required BenchmarkConfig config,
  }) {
    const List<InteractionPhase> phases = InteractionPhase.values;
    SurfaceProjection? sink;
    final BenchmarkMetrics metrics = measureSync(
      () {
        final CachedProjectionMatrix<TTokens, InteractionPhase> matrix =
            CachedProjectionMatrix<TTokens, InteractionPhase>.compute(
              tokens: tokens,
              projector: projector,
              states: phases,
            );
        sink = matrix.project(tokens, InteractionPhase.idle);
      },
      warmupSamples: config.warmupSamples,
      measuredSamples: config.measuredSamples,
      operationsPerSample: phases.length,
    );
    return BenchmarkEntry(
      id: '$label.cold_matrix_compute',
      suite: 'projection',
      description: 'Precompute all InteractionPhase states into matrix',
      metrics: metrics,
      metadata: <String, Object?>{'sinkPresent': sink != null},
    );
  }

  static BenchmarkEntry _measureCachedLookup<TTokens>({
    required TTokens tokens,
    required Projector<TTokens, InteractionPhase> projector,
    required String label,
    required double rawMeanUs,
    required BenchmarkConfig config,
  }) {
    const List<InteractionPhase> phases = InteractionPhase.values;
    final ProjectionMatrixCache cache = ProjectionMatrixCache();
    final CachedProjectionMatrix<TTokens, InteractionPhase> cached = cache
        .resolve<TTokens, InteractionPhase>(
          tokens: tokens,
          projector: projector,
          states: phases,
        );
    SurfaceProjection? sink;
    final BenchmarkMetrics metrics = measureSync(
      () {
        for (int i = 0; i < config.lookupsPerSample; i++) {
          sink = cached.project(tokens, phases[i % phases.length]);
        }
      },
      warmupSamples: config.warmupSamples,
      measuredSamples: config.measuredSamples,
      operationsPerSample: config.lookupsPerSample,
    );
    final double speedup = metrics.meanUs > 0 ? rawMeanUs / metrics.meanUs : 0;
    return BenchmarkEntry(
      id: '$label.cached_lookup',
      suite: 'projection',
      description: 'O(1) CachedProjectionMatrix lookup across phases',
      metrics: metrics,
      metadata: <String, Object?>{
        'speedupVsUncached': speedup,
        'sinkPresent': sink != null,
      },
    );
  }

  static BenchmarkEntry _measureComposedPipeline<TTokens>({
    required TTokens tokens,
    required Projector<TTokens, InteractionPhase> projector,
    required String label,
    required BenchmarkConfig config,
  }) {
    const List<InteractionPhase> phases = InteractionPhase.values;
    final ProjectionMatrixCache cache = ProjectionMatrixCache();
    SurfaceProjection? sink;
    final BenchmarkMetrics metrics = measureSync(
      () {
        for (int i = 0; i < config.lookupsPerSample; i++) {
          final ComposedProjector<TTokens, InteractionPhase> composed =
              projector.compose(<ProjectorModifier>[
                const DenseModifier(),
                const RadiusModifier(8),
                PlatformModifier(config.platform),
              ]);
          final CachedProjectionMatrix<TTokens, InteractionPhase> resolved =
              composed.resolveMatrix(
                tokens: tokens,
                states: phases,
                cache: cache,
              );
          sink = resolved.project(tokens, phases[i % phases.length]);
        }
      },
      warmupSamples: 1,
      measuredSamples: config.measuredSamples,
      operationsPerSample: config.lookupsPerSample,
    );
    final int total = cache.hits + cache.misses;
    return BenchmarkEntry(
      id: '$label.composed_pipeline_cache',
      suite: 'projection',
      description:
          'Rebuilding ComposedProjector chains across rebuilds with cache',
      metrics: metrics,
      metadata: <String, Object?>{
        'cacheHits': cache.hits,
        'cacheMisses': cache.misses,
        'cacheHitRate': total == 0 ? 0.0 : cache.hits / total,
        'sinkPresent': sink != null,
      },
    );
  }
}
