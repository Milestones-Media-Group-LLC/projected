import 'dart:convert';

import 'package:flutter/foundation.dart' show immutable;

import 'benchmark_result.dart';

/// Collection of [BenchmarkEntry] results with Markdown, JSON, and budget helpers.
@immutable
class BenchmarkReport {
  /// Report title displayed in Markdown output.
  final String title;

  /// Ordered benchmark entries collected in this run.
  final List<BenchmarkEntry> entries;

  /// Optional run-level metadata (e.g. build mode, pack IDs, widget counts).
  final Map<String, Object?> metadata;

  /// Creates an immutable [BenchmarkReport].
  BenchmarkReport({
    required this.title,
    required List<BenchmarkEntry> entries,
    Map<String, Object?> metadata = const <String, Object?>{},
  }) : entries = List<BenchmarkEntry>.unmodifiable(entries),
       metadata = Map<String, Object?>.unmodifiable(metadata);

  /// Finds the first [BenchmarkEntry] matching [id], or returns `null`.
  BenchmarkEntry? byId(String id) {
    for (final BenchmarkEntry entry in entries) {
      if (entry.id == id) return entry;
    }
    return null;
  }

  /// Combines this report with [other] into a new [BenchmarkReport].
  BenchmarkReport merge(BenchmarkReport other, {String? title}) {
    return BenchmarkReport(
      title: title ?? this.title,
      entries: <BenchmarkEntry>[...entries, ...other.entries],
      metadata: <String, Object?>{...metadata, ...other.metadata},
    );
  }

  /// Evaluates [budgets] against matching entries and returns all violations.
  List<String> checkBudgets(Iterable<BenchmarkBudget> budgets) {
    final List<String> violations = <String>[];
    for (final BenchmarkBudget budget in budgets) {
      final BenchmarkEntry? entry = byId(budget.entryId);
      if (entry == null) {
        violations.add('Missing benchmark entry for budget: ${budget.entryId}');
        continue;
      }
      violations.addAll(budget.evaluate(entry));
    }
    return violations;
  }

  /// Formats this report as a GitHub-flavored Markdown table.
  String toMarkdown() {
    final StringBuffer out = StringBuffer()
      ..writeln('### $title')
      ..writeln()
      ..writeln(
        '| Benchmark | Suite | Ops/Sample | p50 (us) | p95 (us) | ns/op | Notes |',
      )
      ..writeln('| --- | --- | ---: | ---: | ---: | ---: | --- |');
    for (final BenchmarkEntry entry in entries) {
      final BenchmarkMetrics m = entry.metrics;
      final String notes = _formatMetadata(entry.metadata);
      out.writeln(
        '| `${entry.id}` | ${entry.suite} | ${m.operationsPerSample} | '
        '${m.p50Us.toStringAsFixed(1)} | ${m.p95Us.toStringAsFixed(1)} | '
        '${m.nsPerOp.toStringAsFixed(1)} | $notes |',
      );
    }
    return out.toString();
  }

  /// Serializes this report to a formatted JSON string.
  String toJson({bool pretty = true}) {
    final Map<String, Object?> payload = <String, Object?>{
      'title': title,
      'metadata': metadata,
      'entries': <Map<String, Object?>>[
        for (final BenchmarkEntry e in entries) e.toJson(),
      ],
    };
    return pretty
        ? const JsonEncoder.withIndent('  ').convert(payload)
        : jsonEncode(payload);
  }

  /// Line prefix the `projected benchmark` CLI scans for in test output.
  static const String jsonMarker = 'PROJECTED_BENCHMARK_JSON: ';

  /// Formats the Markdown table plus a single machine-readable JSON line.
  ///
  /// The JSON line starts with [jsonMarker] so `projected benchmark --save`
  /// and `--compare` can recover the report from `flutter test` stdout.
  String toEmission() =>
      '\n${toMarkdown()}\n$jsonMarker${toJson(pretty: false)}';

  /// Prints [toEmission] for CLI and CI consumption.
  void emit() {
    // ignore: avoid_print
    print(toEmission());
  }

  static String _formatMetadata(Map<String, Object?> metadata) {
    if (metadata.isEmpty) return '-';
    return metadata.entries
        .map((MapEntry<String, Object?> e) {
          final Object? v = e.value;
          if (v is double) return '${e.key}=${v.toStringAsFixed(2)}';
          return '${e.key}=$v';
        })
        .join(', ');
  }
}
