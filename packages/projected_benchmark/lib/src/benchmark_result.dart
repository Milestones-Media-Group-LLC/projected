import 'package:flutter/foundation.dart' show immutable;
import 'package:projected/projected.dart';

/// Shared sampling and platform configuration for microbenchmark suites.
@immutable
class BenchmarkConfig {
  /// Number of logical lookup operations executed per measured sample.
  final int lookupsPerSample;

  /// Number of unmeasured warmup rounds executed before timing begins.
  final int warmupSamples;

  /// Number of timed samples collected for percentile calculation.
  final int measuredSamples;

  /// Target platform passed into platform-aware projectors and theme packs.
  final PlatformTarget platform;

  /// Creates an immutable [BenchmarkConfig].
  const BenchmarkConfig({
    this.lookupsPerSample = 2000,
    this.warmupSamples = 5,
    this.measuredSamples = 25,
    this.platform = const AppleTarget(
      input: InputModality.touch,
      windowClass: WindowClass.compact,
      textScaleFactor: 1.0,
    ),
  });
}

/// Statistical timing summary computed from repeated benchmark samples.
@immutable
class BenchmarkMetrics {
  /// Number of measured samples (excluding warmup rounds).
  final int samples;

  /// Number of logical operations performed within each sample.
  final int operationsPerSample;

  /// Arithmetic mean elapsed time per sample in microseconds.
  final double meanUs;

  /// Median (50th percentile) elapsed time per sample in microseconds.
  final double p50Us;

  /// 95th percentile elapsed time per sample in microseconds.
  final double p95Us;

  /// 99th percentile elapsed time per sample in microseconds.
  final double p99Us;

  /// Minimum elapsed sample duration in microseconds.
  final double minUs;

  /// Maximum elapsed sample duration in microseconds.
  final double maxUs;

  /// Creates an immutable [BenchmarkMetrics] summary.
  const BenchmarkMetrics({
    required this.samples,
    required this.operationsPerSample,
    required this.meanUs,
    required this.p50Us,
    required this.p95Us,
    required this.p99Us,
    required this.minUs,
    required this.maxUs,
  });

  /// Computes [BenchmarkMetrics] from raw per-sample durations in microseconds.
  factory BenchmarkMetrics.fromSamples(
    List<int> sampleMicros, {
    int operationsPerSample = 1,
  }) {
    if (sampleMicros.isEmpty) {
      throw ArgumentError.value(
        sampleMicros,
        'sampleMicros',
        'At least one sample is required.',
      );
    }
    if (operationsPerSample <= 0) {
      throw ArgumentError.value(
        operationsPerSample,
        'operationsPerSample',
        'Must be positive.',
      );
    }
    final List<int> sorted = List<int>.of(sampleMicros)..sort();
    final int sum = sorted.fold<int>(0, (int a, int b) => a + b);
    return BenchmarkMetrics(
      samples: sorted.length,
      operationsPerSample: operationsPerSample,
      meanUs: sum / sorted.length,
      p50Us: _percentile(sorted, 0.50),
      p95Us: _percentile(sorted, 0.95),
      p99Us: _percentile(sorted, 0.99),
      minUs: sorted.first.toDouble(),
      maxUs: sorted.last.toDouble(),
    );
  }

  /// Mean time per individual logical operation in nanoseconds.
  double get nsPerOp => (meanUs * 1000.0) / operationsPerSample;

  /// Mean time per individual logical operation in microseconds.
  double get usPerOp => meanUs / operationsPerSample;

  /// Mean throughput in operations per second.
  double get opsPerSecond => meanUs <= 0
      ? double.infinity
      : (operationsPerSample * 1000000.0) / meanUs;

  /// Serializes these metrics to a JSON-compatible map.
  Map<String, Object?> toJson() => <String, Object?>{
    'samples': samples,
    'operationsPerSample': operationsPerSample,
    'meanUs': meanUs,
    'p50Us': p50Us,
    'p95Us': p95Us,
    'p99Us': p99Us,
    'minUs': minUs,
    'maxUs': maxUs,
    'nsPerOp': nsPerOp,
    'opsPerSecond': opsPerSecond.isFinite ? opsPerSecond : null,
  };

  static double _percentile(List<int> sorted, double fraction) {
    if (sorted.length == 1) return sorted.first.toDouble();
    final double index = fraction * (sorted.length - 1);
    final int lower = index.floor();
    final int upper = index.ceil();
    if (lower == upper) return sorted[lower].toDouble();
    final double weight = index - lower;
    return sorted[lower] * (1.0 - weight) + sorted[upper] * weight;
  }
}

/// Single named measurement entry inside a [BenchmarkReport].
@immutable
class BenchmarkEntry {
  /// Stable identifier for regression diffing and budget matching.
  final String id;

  /// Grouping label (for example `projection`, `theme_pack`, or `widget_tree`).
  final String suite;

  /// Human-readable description of what was measured.
  final String description;

  /// Timing statistics for this benchmark.
  final BenchmarkMetrics metrics;

  /// Optional extra counters such as cache hit ratio or widget count.
  final Map<String, Object?> metadata;

  /// Creates an immutable [BenchmarkEntry].
  const BenchmarkEntry({
    required this.id,
    required this.suite,
    required this.description,
    required this.metrics,
    this.metadata = const <String, Object?>{},
  });

  /// Serializes this entry to a JSON-compatible map.
  Map<String, Object?> toJson() => <String, Object?>{
    'id': id,
    'suite': suite,
    'description': description,
    'metrics': metrics.toJson(),
    'metadata': metadata,
  };
}

/// Optional performance budget evaluated against a [BenchmarkEntry].
@immutable
class BenchmarkBudget {
  /// Target [BenchmarkEntry.id] to validate.
  final String entryId;

  /// Optional upper bound on [BenchmarkMetrics.p95Us].
  final double? maxP95Us;

  /// Optional upper bound on [BenchmarkMetrics.nsPerOp].
  final double? maxNsPerOp;

  /// Optional lower bound on `metadata['cacheHitRate']` (0.0 to 1.0).
  final double? minCacheHitRate;

  /// Creates a [BenchmarkBudget] for [entryId].
  const BenchmarkBudget({
    required this.entryId,
    this.maxP95Us,
    this.maxNsPerOp,
    this.minCacheHitRate,
  });

  /// Evaluates this budget against [entry] and returns any violation messages.
  List<String> evaluate(BenchmarkEntry entry) {
    final List<String> failures = <String>[];
    if (maxP95Us != null && entry.metrics.p95Us > maxP95Us!) {
      failures.add(
        '$entryId: p95 ${entry.metrics.p95Us.toStringAsFixed(1)}us '
        'exceeded budget ${maxP95Us!.toStringAsFixed(1)}us',
      );
    }
    if (maxNsPerOp != null && entry.metrics.nsPerOp > maxNsPerOp!) {
      failures.add(
        '$entryId: ${entry.metrics.nsPerOp.toStringAsFixed(1)}ns/op '
        'exceeded budget ${maxNsPerOp!.toStringAsFixed(1)}ns/op',
      );
    }
    if (minCacheHitRate != null) {
      final Object? raw = entry.metadata['cacheHitRate'];
      final double? actual = raw is num ? raw.toDouble() : null;
      if (actual == null || actual < minCacheHitRate!) {
        failures.add(
          '$entryId: cacheHitRate $actual below minimum $minCacheHitRate',
        );
      }
    }
    return failures;
  }
}

/// Measures a synchronous workload across [warmupSamples] and [measuredSamples].
BenchmarkMetrics measureSync(
  void Function() workload, {
  int warmupSamples = 5,
  int measuredSamples = 25,
  int operationsPerSample = 1,
}) {
  for (int i = 0; i < warmupSamples; i++) {
    workload();
  }
  final Stopwatch watch = Stopwatch();
  final List<int> samples = List<int>.filled(measuredSamples, 0);
  for (int i = 0; i < measuredSamples; i++) {
    watch
      ..reset()
      ..start();
    workload();
    watch.stop();
    samples[i] = watch.elapsedMicroseconds;
  }
  return BenchmarkMetrics.fromSamples(
    samples,
    operationsPerSample: operationsPerSample,
  );
}

/// Measures an asynchronous workload across [warmupSamples] and [measuredSamples].
Future<BenchmarkMetrics> measureAsync(
  Future<void> Function() workload, {
  int warmupSamples = 2,
  int measuredSamples = 10,
  int operationsPerSample = 1,
}) async {
  for (int i = 0; i < warmupSamples; i++) {
    await workload();
  }
  final Stopwatch watch = Stopwatch();
  final List<int> samples = List<int>.filled(measuredSamples, 0);
  for (int i = 0; i < measuredSamples; i++) {
    watch
      ..reset()
      ..start();
    await workload();
    watch.stop();
    samples[i] = watch.elapsedMicroseconds;
  }
  return BenchmarkMetrics.fromSamples(
    samples,
    operationsPerSample: operationsPerSample,
  );
}
