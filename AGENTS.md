# Agent Entrypoint — `projected`

Canonical repository guidance lives in [`.context/`](.context/README.md).
Start with [`.context/index.md`](.context/index.md), review the
[invariants](.context/standards/invariants.md),
[coding standards](.context/standards/coding-standards.md),
[knowledge graph](.context/graph/knowledge_graph.yaml), and inspect current work
in the [task board](.context/kanban/board.yaml).

## Core Architectural Invariants (Summary)

- **`INV-01` (Pure Headless Core):** `packages/projected/lib/` imports only `package:flutter/widgets.dart`, `package:flutter/foundation.dart`, and Dart SDK libraries — never `material`, `cupertino`, `material_ui`, or `cupertino_ui`.
- **`INV-02` (Pure Chronos Suite):** `packages/projected_chronos/lib/` imports only `projected` and `flutter/widgets.dart` — never Material or Cupertino.
- **`INV-03` (Pure Dart CLI):** `packages/projected_cli/` imports zero Flutter libraries.
- **`INV-04` (Suite Isolation):** `projected_m3`, `projected_cupertino`, and `projected_chronos` never cross-import one another inside `lib/`.
- **`INV-05` (Workspace & Scratch Hygiene):** No legacy root `lib/`, `test/`, `SAVEPOINT.yaml`, `audit_plan.yaml`, or `melos.yaml`. Place temporary scripts and outputs strictly in `.scratch/`.
- **`INV-06` (Generic Contracts & `stateResolver`):** `InteractiveBoundary` remains generic over `TState extends ProjectedStateInterface`, and components map disabled state centrally via `stateResolver` without inner tap `GestureDetector` overrides.
- **`INV-07` (Adapter Containment & Pure Projections):** Theme bridges live in `adapters/`, styling runs through deterministic `(TTokens, TState) -> SurfaceProjection` functions and optional `ProjectionMatrix` caches.
- **`INV-08` (Modified Git Flow & Version Parity):** Branches target `integration` (rebase-only) -> `main` (merge promotion); root `VERSION` matches all workspace `pubspec.yaml` versions.

## Standard Verification Gate

```bash
dart analyze --fatal-infos
dart run melos run format:check
dart run melos run lint:invariants
dart run melos run test
```
