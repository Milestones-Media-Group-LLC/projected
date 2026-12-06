# Coding Standards

## Dart & Flutter Toolchain

- **SDK Floor:** Dart `^3.9.0`, Flutter `>=3.41.0` (CI pinned on Flutter `3.50.x` in `gitops/ci-flutter`).
- **Workspace Resolution:** Every member package declares `resolution: workspace` and inherits shared Melos 8 scripts from root [`pubspec.yaml`](../../pubspec.yaml).
- **Strict Analyzer Language Flags:** Root [`analysis_options.yaml`](../../analysis_options.yaml) and [`packages/projected_cli/analysis_options.yaml`](../../packages/projected_cli/analysis_options.yaml) enforce:
  - `strict-casts: true`
  - `strict-inference: true`
  - `strict-raw-types: true`
  - CI runs `dart analyze --fatal-infos`.

## Language & Architecture Idioms

- **Dart 3 Primitives:** Use `sealed class` + `final class` leaf types (`PlatformTarget`, `StandardIntent`), exhaustive `switch` expressions, records, and `abstract interface class` contracts.
- **Value Equality & Immutability:** Token models (`M3ColorScheme`, `CupertinoTokens`, `ChronosTokens`) and projections (`SurfaceProjection`, `TextProjection`) are `@immutable` with `const` constructors and `==` / `hashCode`.
- **Color Opacity:** Use `.withValues(alpha: ...)` or `.withAlpha(...)`; avoid deprecated `.withOpacity(...)`.
- **Formatting:** All Dart code under `packages/`, `apps/`, and `tool/` must pass `dart format --output=none --set-exit-if-changed`.
- **Scratch Discipline:** Never leave temporary scripts or test artifacts in the repo root or package trees; place temporary files in `.scratch/`.
