import 'dart:convert';

/// Prefix of the single JSON line emitted by `BenchmarkReport.emit()` in
/// `package:projected_benchmark`.
const String benchmarkJsonMarker = 'PROJECTED_BENCHMARK_JSON: ';

/// Latency metrics the CLI compares for one benchmark entry.
enum BenchmarkMetric {
  /// Median sample latency in microseconds.
  p50('p50Us', 'p50 (us)'),

  /// 95th-percentile sample latency in microseconds.
  p95('p95Us', 'p95 (us)'),

  /// Mean nanoseconds per operation.
  nsPerOp('nsPerOp', 'ns/op');

  const BenchmarkMetric(this.jsonKey, this.label);

  /// Key inside an entry's `metrics` JSON object.
  final String jsonKey;

  /// Column header used in Markdown tables.
  final String label;

  /// Parses CLI spellings such as `p50`, `p95`, or `ns-per-op`.
  static BenchmarkMetric parse(String value) => switch (value) {
    'p50' => BenchmarkMetric.p50,
    'p95' => BenchmarkMetric.p95,
    'ns-per-op' || 'nsPerOp' => BenchmarkMetric.nsPerOp,
    _ => throw FormatException('Unknown benchmark metric: $value'),
  };
}

/// One benchmark entry recovered from a `projected_benchmark` JSON report.
final class SnapshotEntry {
  /// Stable benchmark identifier, e.g. `chronos_filled.cached_lookup`.
  final String id;

  /// Suite name the entry belongs to.
  final String suite;

  /// Original JSON object, preserved verbatim when saving baselines.
  final Map<String, Object?> raw;

  /// Creates an entry from its identifiers and raw JSON object.
  const SnapshotEntry({
    required this.id,
    required this.suite,
    required this.raw,
  });

  /// Parses one entry object from the report `entries` array.
  factory SnapshotEntry.fromJson(Map<String, Object?> json) {
    final Object? id = json['id'];
    if (id is! String || json['metrics'] is! Map) {
      throw const FormatException('Benchmark entry requires id and metrics.');
    }
    return SnapshotEntry(
      id: id,
      suite: json['suite'] as String? ?? '-',
      raw: json,
    );
  }

  /// Reads [metric] from this entry's metrics, or `null` when absent.
  double? metric(BenchmarkMetric metric) {
    final Object? value = (raw['metrics']! as Map)[metric.jsonKey];
    return value is num ? value.toDouble() : null;
  }
}

/// Pure-Dart view of a `BenchmarkReport` JSON document.
final class BenchmarkSnapshot {
  /// Report title.
  final String title;

  /// Entries in report order.
  final List<SnapshotEntry> entries;

  /// Creates a snapshot from a [title] and ordered [entries].
  BenchmarkSnapshot({required this.title, required List<SnapshotEntry> entries})
    : entries = List<SnapshotEntry>.unmodifiable(entries);

  /// Parses a report JSON document (pretty or compact).
  factory BenchmarkSnapshot.parse(String source) {
    final Object? decoded = jsonDecode(source);
    if (decoded is! Map<String, Object?> || decoded['entries'] is! List) {
      throw const FormatException('Benchmark report requires an entries list.');
    }
    return BenchmarkSnapshot(
      title: decoded['title'] as String? ?? 'Benchmark Report',
      entries: <SnapshotEntry>[
        for (final Object? e in decoded['entries']! as List)
          SnapshotEntry.fromJson((e! as Map).cast<String, Object?>()),
      ],
    );
  }

  /// Collects every [benchmarkJsonMarker] line in [output] into one snapshot.
  ///
  /// Returns `null` when the output contains no benchmark reports.
  static BenchmarkSnapshot? fromTestOutput(String output) {
    final List<BenchmarkSnapshot> reports = <BenchmarkSnapshot>[
      for (final String line in const LineSplitter().convert(output))
        if (line.contains(benchmarkJsonMarker))
          BenchmarkSnapshot.parse(
            line.substring(
              line.indexOf(benchmarkJsonMarker) + benchmarkJsonMarker.length,
            ),
          ),
    ];
    if (reports.isEmpty) return null;
    return BenchmarkSnapshot(
      title: reports.length == 1 ? reports.single.title : 'Benchmark Report',
      entries: <SnapshotEntry>[for (final r in reports) ...r.entries],
    );
  }

  /// Selects the lowest-latency entry per benchmark across [runs] using [rankBy].
  ///
  /// Preserves real measurements from individual runs without averaging away
  /// schema fields; useful on noisy/shared CI runners where GC or preemption
  /// spikes individual benchmarks.
  static BenchmarkSnapshot bestOf(
    List<BenchmarkSnapshot> runs, {
    BenchmarkMetric rankBy = BenchmarkMetric.p50,
  }) {
    if (runs.isEmpty) {
      throw ArgumentError.value(runs, 'runs', 'Provide at least one run.');
    }
    if (runs.length == 1) return runs.single;
    final List<SnapshotEntry> best = <SnapshotEntry>[
      for (final SnapshotEntry first in runs.first.entries)
        _pickBest(first, runs, rankBy),
    ];
    return BenchmarkSnapshot(title: runs.first.title, entries: best);
  }

  static SnapshotEntry _pickBest(
    SnapshotEntry seed,
    List<BenchmarkSnapshot> runs,
    BenchmarkMetric rankBy,
  ) {
    SnapshotEntry winner = seed;
    double? bestValue = seed.metric(rankBy);
    for (final BenchmarkSnapshot run in runs.skip(1)) {
      final SnapshotEntry? candidate = run.byId(seed.id);
      final double? value = candidate?.metric(rankBy);
      if (candidate == null || value == null) continue;
      if (bestValue == null || value < bestValue) {
        winner = candidate;
        bestValue = value;
      }
    }
    return winner;
  }

  /// Finds the entry with [id], or `null`.
  SnapshotEntry? byId(String id) {
    for (final SnapshotEntry entry in entries) {
      if (entry.id == id) return entry;
    }
    return null;
  }

  /// Formats a compact Markdown table of p50, p95, and ns/op per entry.
  String toMarkdown() {
    final StringBuffer out = StringBuffer()
      ..writeln('### $title')
      ..writeln()
      ..writeln('| Benchmark | Suite | p50 (us) | p95 (us) | ns/op |')
      ..writeln('| --- | --- | ---: | ---: | ---: |');
    for (final SnapshotEntry e in entries) {
      final String cells = BenchmarkMetric.values
          .map((m) => e.metric(m)?.toStringAsFixed(1) ?? '-')
          .join(' | ');
      out.writeln('| `${e.id}` | ${e.suite} | $cells |');
    }
    return out.toString();
  }

  /// Serializes to pretty JSON compatible with `BenchmarkReport.toJson()`.
  String toJson() =>
      const JsonEncoder.withIndent('  ').convert(<String, Object?>{
        'title': title,
        'entries': <Map<String, Object?>>[for (final e in entries) e.raw],
      });
}
