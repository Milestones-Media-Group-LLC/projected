import 'benchmark_snapshot.dart';

/// Parses `--max-regression` values: `15%`, `15`, or `0.15` all mean 15%.
///
/// Values greater than `1` without a `%` suffix are treated as percentages.
double parseMaxRegression(String value) {
  final String trimmed = value.trim();
  final bool percent = trimmed.endsWith('%');
  final String digits = percent
      ? trimmed.substring(0, trimmed.length - 1)
      : trimmed;
  final double? parsed = double.tryParse(digits);
  if (parsed == null || parsed < 0) {
    throw FormatException('Invalid --max-regression value: $value');
  }
  return percent || parsed > 1 ? parsed / 100 : parsed;
}

/// Per-entry delta between a baseline and the current run.
final class BenchmarkDelta {
  /// Shared benchmark identifier.
  final String id;

  /// Baseline entry.
  final SnapshotEntry baseline;

  /// Current entry.
  final SnapshotEntry current;

  /// Creates a delta row for [id].
  const BenchmarkDelta({
    required this.id,
    required this.baseline,
    required this.current,
  });

  /// Fractional change for [metric] (`0.10` = 10% slower), or `null`.
  double? change(BenchmarkMetric metric) {
    final double? before = baseline.metric(metric);
    final double? after = current.metric(metric);
    if (before == null || after == null || before <= 0) return null;
    return (after - before) / before;
  }
}

/// Result of comparing a current [BenchmarkSnapshot] against a baseline.
final class BenchmarkComparison {
  /// Entries present in both runs.
  final List<BenchmarkDelta> deltas;

  /// Baseline entry IDs missing from the current run.
  final List<String> missing;

  /// Current entry IDs absent from the baseline.
  final List<String> added;

  /// Metric used for the regression gate.
  final BenchmarkMetric gate;

  /// Maximum allowed fractional slowdown on [gate].
  final double maxRegression;

  const BenchmarkComparison._({
    required this.deltas,
    required this.missing,
    required this.added,
    required this.gate,
    required this.maxRegression,
  });

  /// Compares [current] against [baseline], gating on [gate].
  factory BenchmarkComparison.compare({
    required BenchmarkSnapshot baseline,
    required BenchmarkSnapshot current,
    required double maxRegression,
    BenchmarkMetric gate = BenchmarkMetric.p50,
  }) {
    final List<BenchmarkDelta> deltas = <BenchmarkDelta>[];
    final List<String> missing = <String>[];
    for (final SnapshotEntry before in baseline.entries) {
      final SnapshotEntry? after = current.byId(before.id);
      if (after == null) {
        missing.add(before.id);
      } else {
        deltas.add(
          BenchmarkDelta(id: before.id, baseline: before, current: after),
        );
      }
    }
    return BenchmarkComparison._(
      deltas: deltas,
      missing: missing,
      added: <String>[
        for (final e in current.entries)
          if (baseline.byId(e.id) == null) e.id,
      ],
      gate: gate,
      maxRegression: maxRegression,
    );
  }

  /// Deltas whose [gate] slowdown exceeds [maxRegression].
  List<BenchmarkDelta> get regressions => <BenchmarkDelta>[
    for (final BenchmarkDelta d in deltas)
      if ((d.change(gate) ?? 0) > maxRegression) d,
  ];

  /// Whether the comparison passes the regression gate.
  bool get passed => regressions.isEmpty;

  /// Formats a GitHub-flavored Markdown delta table and verdict.
  String toMarkdown() {
    final Set<String> regressed = <String>{for (final r in regressions) r.id};
    final StringBuffer out = StringBuffer()
      ..writeln('### Benchmark Comparison')
      ..writeln()
      ..writeln('| Benchmark | ${_headers()} | Status |')
      ..writeln('| --- |${' ---: |' * BenchmarkMetric.values.length} --- |');
    for (final BenchmarkDelta d in deltas) {
      final String status = regressed.contains(d.id) ? 'REGRESSED' : 'ok';
      out.writeln('| `${d.id}` | ${_cells(d)} | $status |');
    }
    for (final String id in missing) {
      out.writeln(
        '| `$id` |${' - |' * BenchmarkMetric.values.length} missing |',
      );
    }
    for (final String id in added) {
      out.writeln('| `$id` |${' - |' * BenchmarkMetric.values.length} new |');
    }
    final String limit = (maxRegression * 100).toStringAsFixed(1);
    out
      ..writeln()
      ..writeln(
        passed
            ? 'PASS: no ${gate.label} regression above $limit%.'
            : 'FAIL: ${regressed.length} ${gate.label} regression(s) above '
                  '$limit%.',
      );
    return out.toString();
  }

  static String _headers() =>
      BenchmarkMetric.values.map((m) => '${m.label} delta').join(' | ');

  static String _cells(BenchmarkDelta d) =>
      BenchmarkMetric.values.map((m) => _formatChange(d.change(m))).join(' | ');

  static String _formatChange(double? change) {
    if (change == null) return '-';
    final String sign = change > 0 ? '+' : '';
    return '$sign${(change * 100).toStringAsFixed(1)}%';
  }
}
