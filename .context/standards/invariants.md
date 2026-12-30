# Architectural Invariants (`INV-01..INV-08`)

Automated static enforcement for `INV-01..INV-08` lives in [`tool/lint_invariants.dart`](../../tool/lint_invariants.dart).

1. **`INV-01` — Zero Material / Cupertino in Core Engine:**
   - [`packages/projected/lib/`](../../packages/projected/lib/projected.dart) may import only `package:flutter/widgets.dart`, `package:flutter/foundation.dart`, and Dart SDK libraries. Never import `package:flutter/material.dart` or `package:flutter/cupertino.dart`.

2. **`INV-02` — Pure Chronos & Benchmark Suites:**
   - [`packages/projected_chronos/lib/`](../../packages/projected_chronos/lib/projected_chronos.dart) and [`packages/projected_benchmark/lib/`](../../packages/projected_benchmark/lib/projected_benchmark.dart) are built directly on `projected` and `flutter/widgets.dart`. Never import `package:flutter/material.dart` or `package:flutter/cupertino.dart`.

3. **`INV-03` — Pure Dart CLI Tooling:**
   - [`packages/projected_cli/`](../../packages/projected_cli/pubspec.yaml) must remain free of any `package:flutter/` dependencies or imports so token compilation runs in pure Dart environments without Flutter UI bindings.

4. **`INV-04` — Design Suite Isolation:**
   - Design suites (`projected_m3`, `projected_cupertino`, `projected_chronos`) depend strictly on `projected` (plus their respective design foundation) and must never cross-import one another inside `lib/`.

5. **`INV-05` — Workspace Hygiene & Single Source of Truth:**
   - All packages live under `packages/*` and `apps/*` using Dart Pub Workspaces (`resolution: workspace`). Legacy pre-monorepo root `lib/`, `test/`, `SAVEPOINT.yaml`, `audit_plan.yaml`, and `melos.yaml` must not be reintroduced.
   - Temporary scripts, scratch outputs, and reproductions belong strictly in `.scratch/` (gitignored), never in repository root or package trees.

6. **`INV-06` — Generic State Contracts & Centralized `stateResolver`:**
   - Core primitives (`InteractiveBoundary<TState, TIntent>`, `Projector<TTokens, TState>`, `ProjectionMatrix<TTokens, TState>`) must remain generic over `TState extends ProjectedStateInterface` and never downcast or hardcode `InteractionPhase`.
   - Component wrappers map `Set<WidgetState>` and disabled state centrally through `InteractiveBoundary.stateResolver` rather than toggling `explicitState` for disabled callbacks.

7. **`INV-07` — Adapter Containment & Deterministic Pure Projections:**
   - Styling is computed via pure functions `(TTokens, TState) -> SurfaceProjection` / `TextProjection`, composed via fluent decorators (`ProjectorPipeline`) and cached in `ProjectionMatrix` implementations (`M3ProjectionMatrix`) when appropriate.
   - Material and Cupertino theme bridges remain isolated inside their respective `adapters/` files (`m3_adapter.dart`, `cupertino_adapter.dart`).

8. **`INV-08` — Two-Trunk Modified Git Flow & Version Alignment:**
   - Feature/fix/chore branches target `integration` (rebase-only linear history). Production promotions target `main` from same-repo `integration`, `{user}/promote/{slug}`, or `{user}/hotfix/{slug}`. Never backmerge `main -> integration`.
   - Root [`VERSION`](../../VERSION) and all publishable workspace `pubspec.yaml` `version:` fields stay lockstep-aligned via Melos (`dart run tool/sync_version.dart --check`).
