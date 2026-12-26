import 'package:projected/projected.dart';

import 'benchmark_report.dart';
import 'benchmark_result.dart';

/// Standard interactive slots exercised by [ThemePackBenchmarkSuite] by default.
final List<ProjectedSlot<InteractionPhase>> kDefaultBenchmarkSlots =
    List<ProjectedSlot<InteractionPhase>>.unmodifiable(
      <ProjectedSlot<InteractionPhase>>[
        ProjectedSlots.buttonPrimary,
        ProjectedSlots.buttonSecondary,
        ProjectedSlots.buttonOutlined,
        ProjectedSlots.buttonGhost,
        ProjectedSlots.surface,
        ProjectedSlots.panel,
        ProjectedSlots.card,
        ProjectedSlots.textField,
        ProjectedSlots.switchTrackSelected,
        ProjectedSlots.switchThumbSelected,
        ProjectedSlots.checkboxSelected,
        ProjectedSlots.radioSelected,
        ProjectedSlots.sliderActiveTrack,
        ProjectedSlots.sliderThumb,
      ],
    );

/// Benchmarks cold warm-up and hot O(1) slot resolution for any list of
/// [ProjectedThemePack] instances.
abstract final class ThemePackBenchmarkSuite {
  /// Benchmarks every pack in [packs] across all supported [slots] and
  /// [InteractionPhase] values.
  ///
  /// Consumers can pass their own custom [ProjectedThemePack] implementations
  /// alongside built-in packs to compare slot resolution throughput directly.
  static BenchmarkReport run({
    required List<ProjectedThemePack> packs,
    List<ProjectedSlot<InteractionPhase>>? slots,
    BenchmarkConfig config = const BenchmarkConfig(
      warmupSamples: 3,
      measuredSamples: 20,
      platform: LinuxTarget(
        input: InputModality.precisionMouse,
        windowClass: WindowClass.expanded,
        textScaleFactor: 1.0,
      ),
    ),
  }) {
    if (packs.isEmpty) {
      throw ArgumentError.value(packs, 'packs', 'Provide at least one pack.');
    }
    final List<ProjectedSlot<InteractionPhase>> targetSlots =
        slots ?? kDefaultBenchmarkSlots;
    final List<BenchmarkEntry> entries = <BenchmarkEntry>[];

    for (final ProjectedThemePack pack in packs) {
      final List<ProjectedSlot<InteractionPhase>> supported = targetSlots
          .where(pack.hasSlot)
          .toList(growable: false);
      if (supported.isEmpty) continue;
      entries.add(_measureHotSlots(pack, supported, config));
    }

    if (packs.length >= 2) {
      entries.add(_measurePackAlternation(packs, config));
    }

    return BenchmarkReport(
      title: 'Theme Pack Slot Resolution Benchmarks',
      entries: entries,
      metadata: <String, Object?>{
        'packIds': <String>[for (final ProjectedThemePack p in packs) p.id],
        'lookupsPerSample': config.lookupsPerSample,
      },
    );
  }

  static BenchmarkEntry _measureHotSlots(
    ProjectedThemePack pack,
    List<ProjectedSlot<InteractionPhase>> slots,
    BenchmarkConfig config,
  ) {
    const List<InteractionPhase> phases = InteractionPhase.values;
    for (final ProjectedSlot<InteractionPhase> slot in slots) {
      pack.project<InteractionPhase>(
        slot,
        InteractionPhase.idle,
        platformTarget: config.platform,
      );
    }
    SurfaceProjection? sink;
    final BenchmarkMetrics metrics = measureSync(
      () {
        for (int i = 0; i < config.lookupsPerSample; i++) {
          final ProjectedSlot<InteractionPhase> slot = slots[i % slots.length];
          final InteractionPhase phase = phases[i % phases.length];
          sink = pack.project<InteractionPhase>(
            slot,
            phase,
            platformTarget: config.platform,
          );
        }
      },
      warmupSamples: config.warmupSamples,
      measuredSamples: config.measuredSamples,
      operationsPerSample: config.lookupsPerSample,
    );
    return BenchmarkEntry(
      id: 'pack.${pack.id}.hot_resolve',
      suite: 'theme_pack',
      description: 'Hot O(1) slot resolution across ${slots.length} slots',
      metrics: metrics,
      metadata: <String, Object?>{
        'slots': slots.length,
        'sinkPresent': sink != null,
      },
    );
  }

  static BenchmarkEntry _measurePackAlternation(
    List<ProjectedThemePack> packs,
    BenchmarkConfig config,
  ) {
    const List<InteractionPhase> phases = InteractionPhase.values;
    SurfaceProjection? sink;
    final BenchmarkMetrics metrics = measureSync(
      () {
        for (int i = 0; i < config.lookupsPerSample; i++) {
          final ProjectedThemePack pack = packs[i % packs.length];
          final InteractionPhase phase = phases[i % phases.length];
          sink = pack.project<InteractionPhase>(
            ProjectedSlots.buttonPrimary,
            phase,
            platformTarget: config.platform,
          );
        }
      },
      warmupSamples: config.warmupSamples,
      measuredSamples: config.measuredSamples,
      operationsPerSample: config.lookupsPerSample,
    );
    return BenchmarkEntry(
      id: 'pack.multi_pack_alternation',
      suite: 'theme_pack',
      description:
          'Alternating primary button lookup across ${packs.length} packs',
      metrics: metrics,
      metadata: <String, Object?>{
        'packs': packs.length,
        'sinkPresent': sink != null,
      },
    );
  }
}
