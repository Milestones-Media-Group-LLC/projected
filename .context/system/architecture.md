# Workspace Architecture

`projected` is a Dart Pub Workspace and Melos 8 monorepo implementing deterministic, pure-function state projections for Flutter design systems.

## Core Mental Model

Every interactive surface separates **interaction state resolution**, **visual projection**, and **rendering**:

```text
WidgetState / Pointer / Focus
        │
        ▼
InteractiveBoundary<TState, TIntent>   (packages/projected)
        │ stateResolver(Set<WidgetState>) -> TState
        ▼
Projector<TTokens, TState>             (pure function: (tokens, state) -> SurfaceProjection)
        │ optional fluent decorators: .asDense(), .asDanger(), .withRadius(), .withScale()
        │ optional O(1) precomputed cache: ProjectionMatrix<TTokens, TState>
        ▼
ProjectedSurface / ProjectedSurfacePainter
```

## Workspace Packages (`pubspec.yaml`)

| Package | Path | Responsibility | Dependencies |
| --- | --- | --- | --- |
| `projected` | [`packages/projected/`](../../packages/projected/pubspec.yaml) | Headless engine: contracts (`ProjectedStateInterface`, `ProjectedIntentInterface`, `ProjectionMatrix`), `PlatformTarget` sealed hierarchy, `InteractiveBoundary`, `ProjectedSurface`, `ProjectedSurfacePainter`, fluent `ProjectorPipeline` extensions | `flutter` (`widgets`, `foundation` only) |
| `projected_m3` | [`packages/projected_m3/`](../../packages/projected_m3/pubspec.yaml) | Material 3 design system projections (`M3ColorScheme`, `toBoxShadows`, `M3ProjectionMatrix`, `ColorScheme.toM3Tokens()`, M3 buttons, text fields, switches, checkboxes, radios, sliders) | `flutter`, `projected` |
| `projected_cupertino` | [`packages/projected_cupertino/`](../../packages/projected_cupertino/pubspec.yaml) | Apple HIG Cupertino projections (`CupertinoTokens`, `CupertinoThemeData.toCupertinoTokens()`, buttons, glass surfaces, text fields, switches, checkboxes, radios, sliders) | `flutter`, `projected` |
| `projected_chronos` | [`packages/projected_chronos/`](../../packages/projected_chronos/pubspec.yaml) | Flagship high-density telemetry design system (`ChronosTokens` presets: LCARS, Tokyo Night, Catppuccin Mocha, Solarized Dark, Phosphor 84; bracket borders; `LcarsScaffold`; Chronos components) | `flutter`, `projected` |
| `projected_stadium` | [`packages/projected_stadium/`](../../packages/projected_stadium/pubspec.yaml) | High-contrast sports-focused theme pack for RIVET and DNA OS (`StadiumTokens` presets: Night Stadium, Sunlight Sideline, Film Room, Press Box; `withTeamColors`; `StadiumSlots`; `StadiumLiveBadge`, `StadiumOdkSelector`, `StadiumScoreboardStrip`, `StadiumPlayTagButton`, `StadiumTallyBadge`) | `flutter`, `projected` |
| `projected_cli` | [`packages/projected_cli/`](../../packages/projected_cli/pubspec.yaml) | Pure-Dart CLI & W3C design token compiler (`init`, `import`, `add`, `create-pack` commands; `TokenMetadata`, `TokenEmitter`) | Pure Dart (`args`, `code_builder`, `dart_style`, `path`) |
| `example` | [`apps/example/`](../../apps/example/pubspec.yaml) | Multi-suite gallery app showcasing Material 3, Cupertino, Chronos, Stadium, Neo-Brutalist, and custom packs with golden screenshot coverage | `flutter`, all 5 library packages |
