import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projected/projected.dart';
import 'package:projected_benchmark/projected_benchmark.dart';
import 'package:projected_chronos/projected_chronos.dart';
import 'package:projected_cupertino/projected_cupertino.dart';
import 'package:projected_m3/projected_m3.dart';
import 'package:projected_stadium/projected_stadium.dart';

void main() {
  group('BenchmarkMetrics & BenchmarkReport', () {
    test('computes percentiles, nsPerOp, and opsPerSecond accurately', () {
      final BenchmarkMetrics metrics = BenchmarkMetrics.fromSamples(const <int>[
        100,
        200,
        300,
        400,
        500,
      ], operationsPerSample: 100);
      expect(metrics.samples, 5);
      expect(metrics.meanUs, 300.0);
      expect(metrics.p50Us, 300.0);
      expect(metrics.p95Us, closeTo(480.0, 0.01));
      expect(metrics.minUs, 100.0);
      expect(metrics.maxUs, 500.0);
      expect(metrics.nsPerOp, 3000.0);
      expect(metrics.opsPerSecond, closeTo(333333.33, 1.0));
    });

    test('exports Markdown and valid JSON and validates budgets', () {
      final BenchmarkReport report = BenchmarkReport(
        title: 'Unit Test Report',
        entries: <BenchmarkEntry>[
          BenchmarkEntry(
            id: 'cache.lookup',
            suite: 'projection',
            description: 'Hot cache lookup',
            metrics: BenchmarkMetrics.fromSamples(const <int>[
              50,
              60,
              70,
            ], operationsPerSample: 1000),
            metadata: const <String, Object?>{'cacheHitRate': 0.999},
          ),
        ],
      );

      final String markdown = report.toMarkdown();
      expect(markdown, contains('### Unit Test Report'));
      expect(markdown, contains('`cache.lookup`'));

      final Object? decoded = jsonDecode(report.toJson());
      expect(decoded, isA<Map<String, Object?>>());

      expect(
        report.checkBudgets(const <BenchmarkBudget>[
          BenchmarkBudget(
            entryId: 'cache.lookup',
            maxP95Us: 500,
            minCacheHitRate: 0.99,
          ),
        ]),
        isEmpty,
      );

      final List<String> violations = report.checkBudgets(
        const <BenchmarkBudget>[
          BenchmarkBudget(entryId: 'cache.lookup', maxP95Us: 10),
          BenchmarkBudget(entryId: 'missing.entry', maxP95Us: 10),
        ],
      );
      expect(violations, hasLength(2));
    });
  });

  group('ProjectionBenchmarkSuite & ThemePackBenchmarkSuite', () {
    test('proves ComposedProjector preserves >99% cache hit rate', () {
      final BenchmarkReport report =
          ProjectionBenchmarkSuite.run<ChronosTokens>(
            tokens: ChronosTokens.lcars,
            projector: projectChronosFilledButton,
            label: 'chronos_filled',
            config: const BenchmarkConfig(
              lookupsPerSample: 200,
              warmupSamples: 1,
              measuredSamples: 5,
            ),
          );

      expect(report.entries, hasLength(4));
      final BenchmarkEntry? pipeline = report.byId(
        'chronos_filled.composed_pipeline_cache',
      );
      expect(pipeline, isNotNull);
      expect(pipeline!.metadata['cacheMisses'], 1);
      expect(
        report.checkBudgets(const <BenchmarkBudget>[
          BenchmarkBudget(
            entryId: 'chronos_filled.composed_pipeline_cache',
            minCacheHitRate: 0.99,
          ),
        ]),
        isEmpty,
      );
    });

    test('benchmarks all built-in theme packs and alternation', () {
      final ThemeData m3Theme = ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F46E5)),
        useMaterial3: true,
      );
      final List<ProjectedThemePack> packs = <ProjectedThemePack>[
        chronosThemePackPreset(ChronosTheme.lcars),
        m3ThemePack(m3Theme.colorScheme.toM3Tokens()),
        cupertinoThemePack(
          const CupertinoTokens(
            primary: Color(0xFF007AFF),
            onPrimary: Color(0xFFFFFFFF),
            background: Color(0xFFFFFFFF),
            onBackground: Color(0xFF000000),
          ),
        ),
        stadiumThemePackPreset(StadiumPreset.nightStadium),
      ];

      final BenchmarkReport report = ThemePackBenchmarkSuite.run(
        packs: packs,
        config: const BenchmarkConfig(
          lookupsPerSample: 200,
          warmupSamples: 1,
          measuredSamples: 5,
        ),
      );

      expect(report.entries, hasLength(5));
      expect(report.byId('pack.multi_pack_alternation'), isNotNull);
    });
  });

  group('WidgetTreeBenchmarkSuite', () {
    testWidgets('measures mount, churn, pack hot-swap, and Material baseline', (
      WidgetTester tester,
    ) async {
      final ThemeData theme = ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F46E5)),
        useMaterial3: true,
      );
      final BenchmarkReport report = await WidgetTreeBenchmarkSuite.run(
        tester,
        packs: <ProjectedThemePack>[
          chronosThemePackPreset(ChronosTheme.lcars),
          stadiumThemePackPreset(StadiumPreset.nightStadium),
        ],
        config: const WidgetBenchmarkConfig(
          widgetCount: 20,
          warmupSamples: 1,
          measuredSamples: 3,
        ),
        baselines: <WidgetBenchmarkBaseline>[
          WidgetBenchmarkBaseline(
            id: 'material_elevated',
            label: 'material_ui ElevatedButton',
            rootBuilder: (int count, int step) => MaterialApp(
              theme: theme,
              home: Scaffold(
                body: Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: <Widget>[
                    for (int i = 0; i < count; i++)
                      ElevatedButton(
                        onPressed: () {},
                        child: Text('Item $i ${(i + step).isEven ? "*" : ""}'),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );

      expect(report.byId('projected_ui.mount'), isNotNull);
      expect(report.byId('projected_ui.state_churn'), isNotNull);
      expect(report.byId('projected_ui.pack_hotswap'), isNotNull);
      expect(report.byId('baseline.material_elevated.mount'), isNotNull);
      expect(report.byId('baseline.material_elevated.state_churn'), isNotNull);
    });
  });
}
