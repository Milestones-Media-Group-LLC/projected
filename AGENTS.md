# Architectural Contracts

1. **Zero Material Dependency:** Only import `package:flutter/widgets.dart` and `package:flutter/foundation.dart` in `lib/src/core/`. Absolutely NO `package:flutter/material.dart` or `package:material_ui`.
2. **Pure State Projections:** All styling is computed via deterministic pure functions: `Projector<TTokens, TState extends ProjectedStateInterface> = (Tokens, TState) -> Projection`.
3. **Generic State Interfaces:** The core state contracts are `ProjectedStateInterface` and `ProjectedIntentInterface`. Default implementations include `InteractionPhase` and `StandardIntent`.
4. **Multi-Axis Platform Topology:** Use `PlatformTarget` (a Dart 3 sealed class) carrying 3 orthogonal axes: Host OS, Input Modality, and Window Class.
5. **Adapter Containment Shield:** Any material UI or cupertino interoperability must live strictly inside `lib/src/adapters/` leveraging matrix caching (`M3ProjectionMatrix`).
6. **Fluent Decorators:** Use pipeline extensions (e.g., `.asDense()`, `.withRadius()`) to create composable projector variations.
7. **Native Dart 3 Primitives:** Use native sealed classes, pattern matching, records, and exhaustive switch expressions.
8. **Isolated Code Generation:** Use `projected_cli` for compiling design tokens into dart models without polluting the core engine with code-generation dependencies.

9. **Monorepo Topology:** The workspace is a monorepo containing `projected` (core engine), `projected_chronos` (flagship design system), `projected_m3` (Material 3 bridge), and `projected_cupertino` (Cupertino bridge).
