# projected

Deterministic, pure-function state projections for Flutter design systems.

Instead of coupling styling logic to widget trees or global theme inheritance alone, `projected` separates interaction state resolution (`InteractiveBoundary`), pure visual computation (`Projector<TTokens, TState>`), and rendering (`ProjectedSurface` / `ProjectedSurfacePainter`).

## Workspace Packages

| Package | Path | Description |
| --- | --- | --- |
| `projected` | [`packages/projected`](packages/projected/pubspec.yaml) | Headless projection engine, `ProjectedStateInterface`, `ProjectedIntentInterface`, `PlatformTarget`, `InteractiveBoundary`, `ProjectedSurface`, and fluent `Projector` decorators |
| `projected_m3` | [`packages/projected_m3`](packages/projected_m3/pubspec.yaml) | Material 3 projections, `M3ColorScheme`, `M3ProjectionMatrix`, `ColorScheme.toM3Tokens()`, and M3 components |
| `projected_cupertino` | [`packages/projected_cupertino`](packages/projected_cupertino/pubspec.yaml) | Apple HIG Cupertino projections, `CupertinoTokens`, `CupertinoThemeData.toCupertinoTokens()`, and Cupertino components |
| `projected_chronos` | [`packages/projected_chronos`](packages/projected_chronos/pubspec.yaml) | High-density telemetry design system (`LCARS`, `Tokyo Night`, `Catppuccin Mocha`, `Solarized Dark`, `Phosphor 84`), bracket borders, `LcarsScaffold`, and Chronos components |
| `projected_cli` | [`packages/projected_cli`](packages/projected_cli/pubspec.yaml) | Pure-Dart CLI and W3C design token compiler (`init`, `import`, `add`) |
| `example` | [`apps/example`](apps/example/pubspec.yaml) | Multi-suite gallery showcasing Material 3, Cupertino, and Chronos side-by-side |

## Quickstart

Prerequisites: Dart `^3.9.0` and Flutter `>=3.41.0` (CI runs Flutter `3.50.x`).

```bash
dart pub get
dart run melos bootstrap
```

Run the example gallery app:

```bash
flutter run -d chrome --target apps/example/lib/main.dart
```

Compile W3C tokens with `projected_cli`:

```bash
dart run packages/projected_cli/bin/projected.dart import tokens.json -o lib/tokens
```

## Verification Gates

```bash
dart analyze --fatal-infos
dart run melos run format:check
dart run melos run lint:invariants
dart run melos run test
```

If [Task](https://taskfile.dev) is installed, `task check` runs the full local gate. Golden screenshot tests (`@Tags(['golden'])`) are invoked explicitly via `dart run melos run test:goldens`.

## CI/CD & Documentation

- Canonical architecture, invariants (`INV-01..INV-08`), knowledge graph, and Kanban board live under [`.context/index.md`](.context/index.md).
- Workflows under `.github/workflows/` compose reusable pipelines from [`Milestones-Media-Group-LLC/gitops`](https://github.com/Milestones-Media-Group-LLC/gitops) (`ci.yml`, `pr-policy.yml`, `merge-queue.yml`, `notify-monorepo.yml`, `rc-autotag.yml`).
