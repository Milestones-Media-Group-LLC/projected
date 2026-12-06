# Agent Routing Matrix & Domain Ownership

| SME Role | Package / Directory Scope | Responsibilities |
| --- | --- | --- |
| **Core Engine SME** | [`packages/projected/`](../../packages/projected/pubspec.yaml) | Generic `ProjectedStateInterface` / `ProjectedIntentInterface`, `InteractiveBoundary`, `ProjectedSurface`, `PlatformTarget`, fluent `Projector` extensions |
| **Material 3 Suite SME** | [`packages/projected_m3/`](../../packages/projected_m3/pubspec.yaml) | `M3ColorScheme`, `M3ProjectionMatrix`, `ColorScheme.toM3Tokens()`, M3 projectors & components |
| **Cupertino Suite SME** | [`packages/projected_cupertino/`](../../packages/projected_cupertino/pubspec.yaml) | `CupertinoTokens`, `CupertinoThemeData.toCupertinoTokens()`, Cupertino projectors & components |
| **Chronos Suite SME** | [`packages/projected_chronos/`](../../packages/projected_chronos/pubspec.yaml) | `ChronosTokens`, `ChronosBracketBorder`, `LcarsScaffold`, Chronos projectors & components (`INV-02`) |
| **CLI & Codegen SME** | [`packages/projected_cli/`](../../packages/projected_cli/pubspec.yaml) | Pure-Dart W3C token compiler (`TokenMetadata`, `TokenEmitter`) and `projected` CLI (`INV-03`) |
| **Gallery & QA SME** | [`apps/example/`](../../apps/example/pubspec.yaml), [`tool/lint_invariants.dart`](../../tool/lint_invariants.dart) | Multi-suite gallery app, widget & golden tests (`@Tags(['golden'])`), invariant checks |
| **CI/CD & Context SME** | [`.github/`](../../.github/workflows/ci.yml), [`.context/`](../index.md) | GitOps workflow composition, branch rulesets, `VERSION` parity, `.context/` integrity |
