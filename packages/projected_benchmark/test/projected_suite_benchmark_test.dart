@Tags(<String>['benchmark'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projected/projected.dart';
import 'package:projected_benchmark/projected_benchmark.dart';
import 'package:projected_chronos/projected_chronos.dart';
import 'package:projected_cupertino/projected_cupertino.dart';
import 'package:projected_m3/projected_m3.dart';
import 'package:projected_stadium/projected_stadium.dart';

void main() {
  testWidgets('full projected engine, theme-pack, and UI/X benchmark suite', (
    WidgetTester tester,
  ) async {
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

    const BenchmarkConfig microConfig = BenchmarkConfig(
      lookupsPerSample: 5000,
      warmupSamples: 5,
      measuredSamples: 25,
    );
    final BenchmarkReport projection =
        ProjectionBenchmarkSuite.run<ChronosTokens>(
          tokens: ChronosTokens.lcars,
          projector: projectChronosFilledButton,
          label: 'chronos_filled',
          config: microConfig,
        );

    final BenchmarkReport packReport = ThemePackBenchmarkSuite.run(
      packs: packs,
      config: microConfig,
    );

    final BenchmarkReport uiReport = await WidgetTreeBenchmarkSuite.run(
      tester,
      packs: packs,
      config: const WidgetBenchmarkConfig(
        widgetCount: 200,
        warmupSamples: 2,
        measuredSamples: 8,
        label: 'projected_200',
      ),
      baselines: <WidgetBenchmarkBaseline>[
        WidgetBenchmarkBaseline(
          id: 'material_elevated_200',
          label: 'material_ui ElevatedButton (200)',
          rootBuilder: (int count, int step) => MaterialApp(
            theme: m3Theme,
            home: Scaffold(
              body: Wrap(
                spacing: 4,
                runSpacing: 4,
                children: <Widget>[
                  for (int i = 0; i < count; i++)
                    (i + step).isEven
                        ? ElevatedButton(
                            onPressed: () {},
                            child: Text('Item $i'),
                          )
                        : OutlinedButton(
                            onPressed: () {},
                            child: Text('Item $i'),
                          ),
                ],
              ),
            ),
          ),
        ),
      ],
    );

    final BenchmarkReport combined = projection
        .merge(packReport)
        .merge(uiReport, title: 'projected Full Benchmark Suite');

    // Verify deterministic algorithmic invariants (never flaky wall-clock).
    expect(
      combined.checkBudgets(const <BenchmarkBudget>[
        BenchmarkBudget(
          entryId: 'chronos_filled.composed_pipeline_cache',
          minCacheHitRate: 0.999,
        ),
      ]),
      isEmpty,
    );

    // Emit formatted report for CI/local inspection.
    // ignore: avoid_print
    print('\n${combined.toMarkdown()}');
  });
}
