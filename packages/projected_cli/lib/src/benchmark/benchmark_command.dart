import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:args/command_runner.dart';
import 'package:path/path.dart' as p;

import 'benchmark_comparator.dart';
import 'benchmark_scaffold_emitter.dart';
import 'benchmark_snapshot.dart';

/// Exit code and captured stdout from a `flutter test` benchmark run.
typedef BenchmarkRunOutput = ({int exitCode, String stdout});

/// Launches [executable] with [arguments] in [workingDirectory].
typedef BenchmarkProcessRunner = Future<BenchmarkRunOutput> Function(
  String executable,
  List<String> arguments,
  String workingDirectory,
);

/// Streams child output to stderr (keeping CLI stdout clean for Markdown)
/// while capturing child stdout for report extraction.
Future<BenchmarkRunOutput> streamingProcessRunner(
  String executable,
  List<String> arguments,
  String workingDirectory,
) async {
  final Process process = await Process.start(
    executable,
    arguments,
    workingDirectory: workingDirectory,
    runInShell: Platform.isWindows,
  );
  final StringBuffer captured = StringBuffer();
  final Future<void> out = process.stdout.transform(utf8.decoder).forEach((
    String chunk,
  ) {
    captured.write(chunk);
    stderr.write(chunk);
  });
  final Future<void> err = process.stderr.forEach(stderr.add);
  final int code = await process.exitCode;
  await Future.wait(<Future<void>>[out, err]);
  return (exitCode: code, stdout: captured.toString());
}

/// `projected benchmark`: scaffold, run, save, and compare UI/X benchmarks.
class BenchmarkCommand extends Command<void> {
  /// Process launcher used for `flutter test` (injectable for tests).
  final BenchmarkProcessRunner runProcess;

  @override
  final String name = 'benchmark';

  @override
  final String description =
      'Runs `flutter test --tags benchmark`, saves JSON baselines, and gates '
      'regressions.';

  /// Creates the command; tests may inject a fake [runProcess].
  BenchmarkCommand({this.runProcess = streamingProcessRunner}) {
    argParser
      ..addFlag('init', negatable: false, help: 'Scaffold $kBenchmarkTestPath.')
      ..addFlag('force', negatable: false, help: 'Overwrite with --init.')
      ..addOption('dir', abbr: 'd', defaultsTo: '.', help: 'Flutter app root.')
      ..addOption('save', valueHelp: 'path', help: 'Write report JSON.')
      ..addOption('compare', valueHelp: 'path', help: 'Baseline JSON.')
      ..addOption(
        'max-regression',
        defaultsTo: '15%',
        help: 'Allowed slowdown.',
      )
      ..addOption(
        'metric',
        defaultsTo: 'p50',
        allowed: <String>['p50', 'p95', 'ns-per-op'],
        help: 'Metric gated by --compare.',
      )
      ..addOption(
        'runs',
        defaultsTo: '1',
        valueHelp: 'count',
        help: 'Number of runs; keeps the fastest entry per benchmark.',
      )
      ..addOption(
        'flutter',
        defaultsTo: 'flutter',
        help: 'Flutter executable.',
      );
  }

  String get _dir => argResults!['dir'] as String;

  @override
  Future<void> run() async {
    if (argResults!['init'] as bool) {
      _init();
      return;
    }
    final BenchmarkSnapshot? baseline = _loadBaseline();
    if (baseline == null && argResults!['compare'] != null) return;
    final BenchmarkSnapshot? current = await _runBenchmarks();
    if (current == null) return;
    final String? savePath = argResults!['save'] as String?;
    if (savePath != null) {
      File(p.join(_dir, savePath))
        ..parent.createSync(recursive: true)
        ..writeAsStringSync('${current.toJson()}\n');
      stderr.writeln('Saved benchmark baseline to $savePath');
    }
    if (baseline == null) {
      stdout.write(current.toMarkdown());
      return;
    }
    _compare(baseline, current);
  }

  void _init() {
    final File target = File(p.join(_dir, kBenchmarkTestPath));
    if (target.existsSync() && !(argResults!['force'] as bool)) {
      stderr.writeln('${target.path} exists (pass --force to overwrite).');
      exitCode = 73;
      return;
    }
    target
      ..parent.createSync(recursive: true)
      ..writeAsStringSync(BenchmarkScaffoldEmitter().emit(appName: _appName()));
    stdout
      ..writeln('Created ${target.path}')
      ..writeln(
        'Add `projected_benchmark` to dev_dependencies, then run '
        '`projected benchmark`.',
      );
  }

  String _appName() {
    final File pubspec = File(p.join(_dir, 'pubspec.yaml'));
    if (!pubspec.existsSync()) return p.basename(p.canonicalize(_dir));
    final RegExpMatch? match = RegExp(
      r'^name:\s*(\S+)',
      multiLine: true,
    ).firstMatch(pubspec.readAsStringSync());
    return match?.group(1) ?? 'app';
  }

  BenchmarkSnapshot? _loadBaseline() {
    final String? path = argResults!['compare'] as String?;
    if (path == null) return null;
    final File file = File(p.join(_dir, path));
    if (!file.existsSync()) {
      stderr.writeln('Baseline not found: ${file.path}');
      exitCode = 66;
      return null;
    }
    try {
      return BenchmarkSnapshot.parse(file.readAsStringSync());
    } on FormatException catch (error) {
      stderr.writeln('Invalid baseline ${file.path}: ${error.message}');
      exitCode = 65;
      return null;
    }
  }

  int _parseRuns() {
    final String raw = argResults!['runs'] as String;
    final int? parsed = int.tryParse(raw);
    if (parsed == null || parsed < 1) {
      throw UsageException(
        'Invalid --runs value "$raw". Expected a positive integer.',
        usage,
      );
    }
    return parsed;
  }

  Future<BenchmarkSnapshot?> _runBenchmarks() async {
    final int runs = _parseRuns();
    final BenchmarkMetric rankBy = BenchmarkMetric.parse(
      argResults!['metric'] as String,
    );
    final List<BenchmarkSnapshot> snapshots = <BenchmarkSnapshot>[];
    for (int i = 1; i <= runs; i++) {
      if (runs > 1) stderr.writeln('Benchmark run $i/$runs...');
      final BenchmarkSnapshot? snapshot = await _runOnce();
      if (snapshot == null) return null;
      snapshots.add(snapshot);
    }
    return BenchmarkSnapshot.bestOf(snapshots, rankBy: rankBy);
  }

  Future<BenchmarkSnapshot?> _runOnce() async {
    final BenchmarkRunOutput output = await runProcess(
      argResults!['flutter'] as String,
      <String>[
        'test',
        '--tags',
        'benchmark',
        '--reporter',
        'expanded',
        ...argResults!.rest,
      ],
      _dir,
    );
    if (output.exitCode != 0) {
      stderr.writeln('flutter test failed with exit code ${output.exitCode}.');
      exitCode = output.exitCode;
      return null;
    }
    final BenchmarkSnapshot? snapshot = BenchmarkSnapshot.fromTestOutput(
      output.stdout,
    );
    if (snapshot == null) {
      stderr.writeln(
        'No benchmark reports found. Call `report.emit()` in a test tagged '
        "@Tags(['benchmark']) (see `projected benchmark --init`).",
      );
      exitCode = 65;
    }
    return snapshot;
  }

  void _compare(BenchmarkSnapshot baseline, BenchmarkSnapshot current) {
    final double maxRegression;
    try {
      maxRegression = parseMaxRegression(
        argResults!['max-regression'] as String,
      );
    } on FormatException catch (error) {
      throw UsageException(error.message, usage);
    }
    final BenchmarkComparison comparison = BenchmarkComparison.compare(
      baseline: baseline,
      current: current,
      maxRegression: maxRegression,
      gate: BenchmarkMetric.parse(argResults!['metric'] as String),
    );
    stdout.write(comparison.toMarkdown());
    if (!comparison.passed) exitCode = 1;
  }
}
