import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

import 'benchmark_report.dart';
import 'benchmark_result.dart';

/// Builder producing a single widget item for [WidgetTreeBenchmarkSuite].
typedef BenchmarkItemBuilder = Widget Function(int index, bool toggled);

/// Configuration controlling widget count, sampling, and custom item building
/// for [WidgetTreeBenchmarkSuite].
@immutable
class WidgetBenchmarkConfig {
  /// Number of items mounted inside the benchmark viewport.
  final int widgetCount;

  /// Number of unmeasured warmup pump rounds.
  final int warmupSamples;

  /// Number of timed pump rounds collected per benchmark entry.
  final int measuredSamples;

  /// Entry ID prefix for the projected widget measurements.
  final String label;

  /// Optional custom widget builder exercised inside [ProjectedThemePackScope].
  final BenchmarkItemBuilder? itemBuilder;

  /// Creates an immutable [WidgetBenchmarkConfig].
  const WidgetBenchmarkConfig({
    this.widgetCount = 120,
    this.warmupSamples = 2,
    this.measuredSamples = 8,
    this.label = 'projected_ui',
    this.itemBuilder,
  });
}

/// Optional baseline widget tree builder used to compare a consumer's
/// `projected` implementation against an existing UI stack (for example
/// Material or Cupertino widgets).
@immutable
class WidgetBenchmarkBaseline {
  /// Identifier suffix used in [BenchmarkEntry.id] (e.g. `material_elevated`).
  final String id;

  /// Human-readable label describing the baseline widget implementation.
  final String label;

  /// Builds the full test root wrapping `count` items at toggle step `step`.
  final Widget Function(int count, int step) rootBuilder;

  /// Creates a [WidgetBenchmarkBaseline] comparison target.
  const WidgetBenchmarkBaseline({
    required this.id,
    required this.label,
    required this.rootBuilder,
  });
}

/// Widget-tree benchmark harness for measuring dense mount, state-churn
/// rebuilds, runtime [ProjectedThemePack] hot-swaps, and optional baseline
/// comparisons inside `flutter test`.
abstract final class WidgetTreeBenchmarkSuite {
  /// Runs mount, rebuild churn, pack hot-swap, and optional [baselines]
  /// benchmarks using [tester].
  ///
  /// Consumers can pass their own [packs] and custom
  /// [WidgetBenchmarkConfig.itemBuilder] to benchmark their actual application
  /// controls under [ProjectedThemePackScope].
  static Future<BenchmarkReport> run(
    WidgetTester tester, {
    required List<ProjectedThemePack> packs,
    WidgetBenchmarkConfig config = const WidgetBenchmarkConfig(),
    List<WidgetBenchmarkBaseline> baselines = const <WidgetBenchmarkBaseline>[],
  }) async {
    if (packs.isEmpty) {
      throw ArgumentError.value(packs, 'packs', 'Provide at least one pack.');
    }
    final BenchmarkItemBuilder buildItem =
        config.itemBuilder ?? _defaultProjectedItem;
    final List<BenchmarkEntry> entries = <BenchmarkEntry>[
      await _measureMount(tester, packs.first, config, buildItem),
      await _measureChurn(tester, packs.first, config, buildItem),
      if (packs.length >= 2)
        await _measureHotSwap(tester, packs, config, buildItem),
    ];

    for (final WidgetBenchmarkBaseline baseline in baselines) {
      entries.addAll(await _measureBaseline(tester, baseline, config));
    }

    return BenchmarkReport(
      title: 'Widget Tree Benchmarks (${config.label})',
      entries: entries,
      metadata: <String, Object?>{
        'widgetCount': config.widgetCount,
        'measuredSamples': config.measuredSamples,
      },
    );
  }

  static Future<BenchmarkEntry> _measureMount(
    WidgetTester tester,
    ProjectedThemePack pack,
    WidgetBenchmarkConfig config,
    BenchmarkItemBuilder buildItem,
  ) async {
    int mountKey = 0;
    final BenchmarkMetrics metrics = await measureAsync(
      () async {
        mountKey++;
        await tester.pumpWidget(
          _buildProjectedRoot(
            pack,
            config.widgetCount,
            0,
            buildItem,
            key: ValueKey<int>(mountKey),
          ),
        );
      },
      warmupSamples: config.warmupSamples,
      measuredSamples: config.measuredSamples,
      operationsPerSample: config.widgetCount,
    );
    return BenchmarkEntry(
      id: '${config.label}.mount',
      suite: 'widget_tree',
      description: 'Mount ${config.widgetCount} widgets under ${pack.id}',
      metrics: metrics,
      metadata: <String, Object?>{
        'widgets': config.widgetCount,
        'pack': pack.id,
      },
    );
  }

  static Future<BenchmarkEntry> _measureChurn(
    WidgetTester tester,
    ProjectedThemePack pack,
    WidgetBenchmarkConfig config,
    BenchmarkItemBuilder buildItem,
  ) async {
    int step = 0;
    await tester.pumpWidget(
      _buildProjectedRoot(pack, config.widgetCount, step, buildItem),
    );
    final BenchmarkMetrics metrics = await measureAsync(
      () async {
        step++;
        await tester.pumpWidget(
          _buildProjectedRoot(pack, config.widgetCount, step, buildItem),
        );
      },
      warmupSamples: config.warmupSamples,
      measuredSamples: config.measuredSamples,
      operationsPerSample: config.widgetCount,
    );
    return BenchmarkEntry(
      id: '${config.label}.state_churn',
      suite: 'widget_tree',
      description: 'Toggle state across ${config.widgetCount} mounted widgets',
      metrics: metrics,
      metadata: <String, Object?>{
        'widgets': config.widgetCount,
        'pack': pack.id,
      },
    );
  }

  static Future<BenchmarkEntry> _measureHotSwap(
    WidgetTester tester,
    List<ProjectedThemePack> packs,
    WidgetBenchmarkConfig config,
    BenchmarkItemBuilder buildItem,
  ) async {
    int packIndex = 0;
    final BenchmarkMetrics metrics = await measureAsync(
      () async {
        packIndex = (packIndex + 1) % packs.length;
        await tester.pumpWidget(
          _buildProjectedRoot(
            packs[packIndex],
            config.widgetCount,
            0,
            buildItem,
          ),
        );
      },
      warmupSamples: config.warmupSamples,
      measuredSamples: config.measuredSamples,
      operationsPerSample: config.widgetCount,
    );
    return BenchmarkEntry(
      id: '${config.label}.pack_hotswap',
      suite: 'widget_tree',
      description:
          'Runtime theme-pack hot-swap across ${config.widgetCount} widgets',
      metrics: metrics,
      metadata: <String, Object?>{
        'widgets': config.widgetCount,
        'packs': packs.length,
      },
    );
  }

  static Future<List<BenchmarkEntry>> _measureBaseline(
    WidgetTester tester,
    WidgetBenchmarkBaseline baseline,
    WidgetBenchmarkConfig config,
  ) async {
    int mountSeq = 0;
    final BenchmarkMetrics mountMetrics = await measureAsync(
      () async {
        mountSeq++;
        await tester.pumpWidget(
          KeyedSubtree(
            key: ValueKey<String>('${baseline.id}_$mountSeq'),
            child: baseline.rootBuilder(config.widgetCount, 0),
          ),
        );
      },
      warmupSamples: config.warmupSamples,
      measuredSamples: config.measuredSamples,
      operationsPerSample: config.widgetCount,
    );

    int step = 0;
    await tester.pumpWidget(baseline.rootBuilder(config.widgetCount, step));
    final BenchmarkMetrics churnMetrics = await measureAsync(
      () async {
        step++;
        await tester.pumpWidget(baseline.rootBuilder(config.widgetCount, step));
      },
      warmupSamples: config.warmupSamples,
      measuredSamples: config.measuredSamples,
      operationsPerSample: config.widgetCount,
    );

    return <BenchmarkEntry>[
      BenchmarkEntry(
        id: 'baseline.${baseline.id}.mount',
        suite: 'widget_tree',
        description:
            'Baseline mount (${config.widgetCount}): ${baseline.label}',
        metrics: mountMetrics,
        metadata: <String, Object?>{'widgets': config.widgetCount},
      ),
      BenchmarkEntry(
        id: 'baseline.${baseline.id}.state_churn',
        suite: 'widget_tree',
        description:
            'Baseline state churn (${config.widgetCount}): ${baseline.label}',
        metrics: churnMetrics,
        metadata: <String, Object?>{'widgets': config.widgetCount},
      ),
    ];
  }

  static Widget _buildProjectedRoot(
    ProjectedThemePack pack,
    int count,
    int step,
    BenchmarkItemBuilder buildItem, {
    Key? key,
  }) {
    return Directionality(
      key: key,
      textDirection: TextDirection.ltr,
      child: ProjectedThemePackScope(
        pack: pack,
        child: Wrap(
          spacing: 4,
          runSpacing: 4,
          children: <Widget>[
            for (int i = 0; i < count; i++) buildItem(i, (i + step).isEven),
          ],
        ),
      ),
    );
  }

  static Widget _defaultProjectedItem(int index, bool toggled) {
    return ProjectedButton(
      slot: toggled
          ? ProjectedSlots.buttonPrimary
          : ProjectedSlots.buttonOutlined,
      onPressed: () {},
      child: Text('Item $index'),
    );
  }
}
