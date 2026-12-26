import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import 'package:projected_benchmark/projected_benchmark.dart';

@immutable
class _AppTokens {
  const _AppTokens();
  final Color primary = const Color(0xFF00D4AA);
  final Color onPrimary = const Color(0xFF06161B);
  final Color border = const Color(0xFF2B4154);
}

SurfaceProjection _projectPrimaryButton(
  _AppTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: phase == InteractionPhase.pressed
          ? tokens.primary.withValues(alpha: 0.85)
          : tokens.primary,
      borderRadius: BorderRadius.circular(10),
    ),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    textStyle: TextStyle(color: tokens.onPrimary, fontWeight: FontWeight.w600),
  );
}

TypedProjectedThemePack<_AppTokens> _buildAppPack() {
  return ProjectedThemePack.define<_AppTokens>(
    id: 'example.app_brand',
    tokens: const _AppTokens(),
    registerSlots: (ProjectedSlotRegistry<_AppTokens> slots) {
      slots.register<InteractionPhase>(
        ProjectedSlots.buttonPrimary,
        _projectPrimaryButton,
      );
      slots.register<InteractionPhase>(
        ProjectedSlots.buttonOutlined,
        (_AppTokens tokens, InteractionPhase phase) => SurfaceProjection(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: tokens.border),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        ),
      );
    },
  );
}

/// Runs a standalone consumer benchmark against a custom [ProjectedThemePack]
/// and prints the Markdown summary.
void main() {
  const BenchmarkConfig config = BenchmarkConfig(lookupsPerSample: 1000);
  final BenchmarkReport projection = ProjectionBenchmarkSuite.run<_AppTokens>(
    tokens: const _AppTokens(),
    projector: _projectPrimaryButton,
    label: 'app_brand_button',
    config: config,
  );
  final BenchmarkReport pack = ThemePackBenchmarkSuite.run(
    packs: <ProjectedThemePack>[_buildAppPack()],
    config: config,
  );
  final BenchmarkReport report = projection.merge(
    pack,
    title: 'Consumer Brand Pack Benchmark',
  );
  debugPrint(report.toMarkdown());
}
