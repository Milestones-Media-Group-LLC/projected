import 'dart:io';

import 'package:args/command_runner.dart';
import 'package:path/path.dart' as p;
import 'package:projected_cli/projected_cli.dart';
import 'package:test/test.dart';

String _report(Map<String, double> p50ById, {String title = 'Suite'}) {
  final String entries = p50ById.entries
      .map(
        (e) =>
            '{"id":"${e.key}","suite":"projection","description":"d",'
            '"metrics":{"p50Us":${e.value},"p95Us":${e.value * 2},'
            '"nsPerOp":${e.value * 10}},"metadata":{}}',
      )
      .join(',');
  return '{"title":"$title","metadata":{},"entries":[$entries]}';
}

void main() {
  group('BenchmarkSnapshot', () {
    test('round-trips report JSON and preserves raw entries', () {
      final BenchmarkSnapshot snapshot = BenchmarkSnapshot.parse(
        _report(<String, double>{'a': 1.5}),
      );
      final BenchmarkSnapshot again = BenchmarkSnapshot.parse(
        snapshot.toJson(),
      );
      expect(again.title, 'Suite');
      expect(again.byId('a')!.metric(BenchmarkMetric.p95), 3.0);
      expect(again.byId('a')!.raw['description'], 'd');
    });

    test('merges every marker line from flutter test output', () {
      final String output = [
        '00:01 +0: loading',
        '$benchmarkJsonMarker${_report(<String, double>{'a': 1})}',
        'noise',
        '$benchmarkJsonMarker${_report(<String, double>{'b': 2})}',
      ].join('\n');
      final BenchmarkSnapshot snapshot = BenchmarkSnapshot.fromTestOutput(
        output,
      )!;
      expect(snapshot.entries.map((e) => e.id), <String>['a', 'b']);
      expect(snapshot.toMarkdown(), contains('| `b` | projection | 2.0 |'));
    });

    test('returns null without markers and rejects malformed reports', () {
      expect(BenchmarkSnapshot.fromTestOutput('all tests passed'), isNull);
      expect(
        () => BenchmarkSnapshot.parse('{"title":"x"}'),
        throwsFormatException,
      );
    });

    test('bestOf keeps the fastest authentic entry per benchmark', () {
      final BenchmarkSnapshot r1 = BenchmarkSnapshot.parse(
        _report(<String, double>{'a': 10, 'b': 30}),
      );
      final BenchmarkSnapshot r2 = BenchmarkSnapshot.parse(
        _report(<String, double>{'a': 25, 'b': 12}),
      );
      final BenchmarkSnapshot best = BenchmarkSnapshot.bestOf(
        <BenchmarkSnapshot>[r1, r2],
      );
      expect(best.byId('a')!.metric(BenchmarkMetric.p50), 10);
      expect(best.byId('b')!.metric(BenchmarkMetric.p50), 12);
      expect(
        () => BenchmarkSnapshot.bestOf(<BenchmarkSnapshot>[]),
        throwsArgumentError,
      );
    });
  });

  group('parseMaxRegression', () {
    test('accepts percent, whole-number, and fractional spellings', () {
      expect(parseMaxRegression('15%'), closeTo(0.15, 1e-9));
      expect(parseMaxRegression('15'), closeTo(0.15, 1e-9));
      expect(parseMaxRegression('0.15'), closeTo(0.15, 1e-9));
      expect(() => parseMaxRegression('fast'), throwsFormatException);
      expect(() => parseMaxRegression('-5%'), throwsFormatException);
    });
  });

  group('BenchmarkComparison', () {
    final BenchmarkSnapshot baseline = BenchmarkSnapshot.parse(
      _report(<String, double>{'steady': 10, 'slower': 10, 'gone': 10}),
    );
    final BenchmarkSnapshot current = BenchmarkSnapshot.parse(
      _report(<String, double>{'steady': 9, 'slower': 13, 'fresh': 1}),
    );

    test('flags regressions above the threshold on the gate metric', () {
      final BenchmarkComparison result = BenchmarkComparison.compare(
        baseline: baseline,
        current: current,
        maxRegression: 0.15,
      );
      expect(result.passed, isFalse);
      expect(result.regressions.single.id, 'slower');
      expect(result.missing, <String>['gone']);
      expect(result.added, <String>['fresh']);
      final String md = result.toMarkdown();
      expect(
        md,
        contains('| `slower` | +30.0% | +30.0% | +30.0% | REGRESSED |'),
      );
      expect(md, contains('| `steady` | -10.0% | -10.0% | -10.0% | ok |'));
      expect(md, contains('FAIL: 1 p50 (us) regression(s) above 15.0%.'));
    });

    test('passes when slowdowns stay within the threshold', () {
      final BenchmarkComparison result = BenchmarkComparison.compare(
        baseline: baseline,
        current: current,
        maxRegression: 0.5,
        gate: BenchmarkMetric.parse('ns-per-op'),
      );
      expect(result.passed, isTrue);
      expect(result.toMarkdown(), contains('PASS'));
    });
  });

  group('BenchmarkScaffoldEmitter', () {
    test('emits a formatted, tagged benchmark test', () {
      final String code = BenchmarkScaffoldEmitter().emit(appName: 'my_app');
      expect(code, contains("@Tags(<String>['benchmark'])"));
      expect(
        code,
        contains(
          "import 'package:projected_benchmark/projected_benchmark.dart';",
        ),
      );
      expect(code, contains("title: 'my_app Benchmarks'"));
      expect(code, contains('.emit();'));
    });
  });

  group('BenchmarkCommand', () {
    late Directory tempDir;
    late List<List<String>> calls;

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync('projected_bench_cmd_');
      calls = <List<String>>[];
    });

    tearDown(() {
      exitCode = 0;
      tempDir.deleteSync(recursive: true);
    });

    Future<void> run(List<String> args, {String stdout = '', int code = 0}) {
      final CommandRunner<void> runner = CommandRunner<void>('projected', 't')
        ..addCommand(
          BenchmarkCommand(
            runProcess: (String exe, List<String> argv, String dir) async {
              calls.add(<String>[exe, ...argv, dir]);
              return (exitCode: code, stdout: stdout);
            },
          ),
        );
      return runner.run(<String>['benchmark', '--dir', tempDir.path, ...args]);
    }

    test('--init scaffolds the test and refuses to overwrite', () async {
      File(p.join(tempDir.path, 'pubspec.yaml'))
          .writeAsStringSync('name: demo\n');
      await run(<String>['--init']);
      final File test = File(p.join(tempDir.path, kBenchmarkTestPath));
      expect(test.readAsStringSync(), contains('demo Benchmarks'));
      expect(calls, isEmpty);
      await run(<String>['--init']);
      expect(exitCode, 73);
    });

    test('runs flutter test --tags benchmark and saves the baseline', () async {
      final String out =
          '$benchmarkJsonMarker${_report(<String, double>{'a': 1})}';
      await run(<String>['--save', 'bench.json'], stdout: out);
      expect(calls.single.sublist(0, 4), <String>[
        'flutter',
        'test',
        '--tags',
        'benchmark',
      ]);
      final File saved = File(p.join(tempDir.path, 'bench.json'));
      expect(
        BenchmarkSnapshot.parse(saved.readAsStringSync()).byId('a'),
        isNotNull,
      );
      expect(exitCode, 0);
    });

    test(
      '--compare exits 1 on regression and 66 on missing baseline',
      () async {
        File(p.join(tempDir.path, 'base.json'))
            .writeAsStringSync(_report(<String, double>{'a': 1}));
        final String slower =
            '$benchmarkJsonMarker${_report(<String, double>{'a': 2})}';
        await run(<String>['--compare', 'base.json'], stdout: slower);
        expect(exitCode, 1);
        exitCode = 0;
        await run(<String>['--compare', 'nope.json']);
        expect(exitCode, 66);
        expect(calls, hasLength(1));
      },
    );

    test('propagates flutter failures and missing report output', () async {
      await run(<String>[], code: 3);
      expect(exitCode, 3);
      exitCode = 0;
      await run(<String>[], stdout: 'no reports');
      expect(exitCode, 65);
    });

    test(
      '--runs executes N times and saves best entry per benchmark',
      () async {
        final List<String> outputs = <String>[
          '$benchmarkJsonMarker${_report(<String, double>{'a': 20, 'b': 10})}',
          '$benchmarkJsonMarker${_report(<String, double>{'a': 8, 'b': 30})}',
        ];
        int index = 0;
        final CommandRunner<void> runner = CommandRunner<void>('projected', 't')
          ..addCommand(
            BenchmarkCommand(
              runProcess: (String exe, List<String> argv, String dir) async {
                calls.add(<String>[exe, ...argv, dir]);
                return (exitCode: 0, stdout: outputs[index++]);
              },
            ),
          );
        await runner.run(<String>[
          'benchmark',
          '--dir',
          tempDir.path,
          '--runs',
          '2',
          '--save',
          'best.json',
        ]);
        expect(calls, hasLength(2));
        final BenchmarkSnapshot saved = BenchmarkSnapshot.parse(
          File(p.join(tempDir.path, 'best.json')).readAsStringSync(),
        );
        expect(saved.byId('a')!.metric(BenchmarkMetric.p50), 8);
        expect(saved.byId('b')!.metric(BenchmarkMetric.p50), 10);
        expect(exitCode, 0);
      },
    );

    test('rejects non-positive or non-integer --runs', () async {
      await expectLater(
        run(<String>['--runs', '0']),
        throwsA(isA<UsageException>()),
      );
      await expectLater(
        run(<String>['--runs', 'many']),
        throwsA(isA<UsageException>()),
      );
      expect(calls, isEmpty);
    });
  });
}
