# Changelog

All notable changes to `projected` are documented in this file.

## [0.1.1] - 2026-12-29

### Changed
- Added `homepage` metadata across `projected`, `projected_chronos`, `projected_cli`, `projected_cupertino`, and `projected_m3` for `pub.dev` scoring.
- Completed public API Dartdoc coverage in `projected_cupertino` and `projected_m3` targeting 160/160 `pana` scores.
- Cleaned up public repository documentation, `.context/` metadata, and SHA-pinned GitHub Actions workflows.
- Extracted the sports-focused theme pack into its own repository and tidied benchmark dev dependencies.

## [0.1.0] - 2026-12-06

### Modernized
- Migrated to Dart Pub Workspaces (`resolution: workspace`), Melos 8 (`^8.0.0`), Dart `^3.9.0`, `flutter_lints: ^6.0.0`, `lints: ^6.0.0`, and `dart_style: ^3.0.0`.
- Enabled strict analyzer language checks (`strict-casts`, `strict-inference`, `strict-raw-types`) across all packages, `apps/example`, and `tool/`.
- Removed duplicate legacy root `lib/`, `test/`, `.idea/`, `SAVEPOINT.yaml`, `audit_plan.yaml`, and `melos.yaml` after migrating unmigrated unit tests into workspace packages.
- Completed audit finding `F002` by centralizing disabled state derivation inside `InteractiveBoundary.stateResolver`.
- Removed redundant nested `GestureDetector` wrappers in Switch, Checkbox, Radio, and TextField components across `projected_m3`, `projected_cupertino`, and `projected_chronos`.
- Fixed `projected_cli` string interpolations, `dart_style` v3 formatting, strict typing, non-zero error exit codes, and `add` command path-traversal hardening.
- Tagged golden screenshot tests (`@Tags(['golden'])`) and added automated architectural invariant enforcement (`tool/lint_invariants.dart`).
- Established canonical `.context/` knowledge graph, contract registry, invariants, Kanban board, root agent shims, `Taskfile.yml`, `VERSION`, and GitHub Actions CI/CD workflows.

### Initial Release Foundation (M1–M18)
- Pure headless `projected` engine with generic `ProjectedStateInterface` and `ProjectedIntentInterface`, `PlatformTarget` sealed hierarchy, `InteractiveBoundary`, `ProjectedSurface`, `ProjectedSurfacePainter`, and fluent `Projector` pipeline extensions.
- Design system projection suites: `projected_m3`, `projected_cupertino`, and `projected_chronos` (Buttons, TextFields, Switches, Checkboxes, Radios, Sliders, Panels, LCARS scaffold).
- `projected_cli` W3C design token compiler and `apps/example` interactive gallery.
