# Changelog

## 0.1.1

- Cleaned up benchmark dev dependencies and tests after sports pack extraction.

## 0.1.0

- Initial release of `projected_benchmark`:
  - `BenchmarkMetrics`, `BenchmarkEntry`, `BenchmarkBudget`, and `BenchmarkReport` (Markdown + JSON export and budget validation).
  - `ProjectionBenchmarkSuite` for cached vs. uncached projection latency and `ComposedProjector` pipeline cache-hit benchmarking.
  - `ThemePackBenchmarkSuite` for cold warm-up and hot O(1) slot resolution across any `ProjectedThemePack`.
  - `WidgetTreeBenchmarkSuite` for dense widget mount, interaction churn, runtime theme-pack hot-swap, and optional baseline widget comparison.
