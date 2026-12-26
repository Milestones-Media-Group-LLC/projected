# projected_benchmark

Reusable benchmarking harness and UI/X performance testbed for [`projected`](https://pub.dev/packages/projected) theme packs and consuming Flutter applications.

`projected_benchmark` serves two roles:
1. **Engine & Pack Verification:** Benchmarks `projected`'s O(1) `ProjectionMatrixCache`, `ComposedProjector` fluent pipelines, and multi-pack runtime hot-swaps.
2. **Consumer UI/X Testbed:** Add `projected_benchmark` to your app's `dev_dependencies` to benchmark your own custom `ProjectedThemePack`, measure mount / state-churn / hot-swap latency, and compare your projected widgets against legacy Material or Cupertino baselines.

## Quick Start

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_benchmark/projected_benchmark.dart';

void main() {
  testWidgets('benchmark MyApp theme pack', (WidgetTester tester) async {
    final BenchmarkReport packReport = ThemePackBenchmarkSuite.run(
      packs: <ProjectedThemePack>[myBrandPack],
    );
    final BenchmarkReport uiReport = await WidgetTreeBenchmarkSuite.run(
      tester,
      packs: <ProjectedThemePack>[myBrandPack, myAlternatePack],
      config: const WidgetBenchmarkConfig(widgetCount: 200),
    );

    final BenchmarkReport combined = packReport.merge(uiReport);
    // Prints a Markdown table plus a JSON line parsed by `projected benchmark`.
    combined.emit();
  });
}
```

Tag benchmark files with `@Tags(['benchmark'])` so they stay out of your default `flutter test` run.

## CLI: Baselines and Regression Gates

The pure-Dart `projected_cli` package wraps this harness:

```sh
dart pub global activate projected_cli
projected benchmark --init                       # scaffold test/projected_benchmark_test.dart
projected benchmark                              # run `flutter test --tags benchmark`
projected benchmark --save benchmark.json        # persist a baseline
projected benchmark --compare benchmark.json --max-regression 15%
```

`--compare` prints a p50/p95/ns-per-op delta table and exits with code 1 when any entry regresses past the threshold.

## License

See the `LICENSE` file in the package root for license terms.
