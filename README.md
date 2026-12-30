# projected

Deterministic, pure-function state projections for Flutter design systems.

Instead of coupling styling logic to widget trees or global theme inheritance alone, `projected` separates interaction state resolution (`InteractiveBoundary`), pure visual computation (`Projector<TTokens, TState>`), and rendering (`ProjectedSurface` / `ProjectedSurfacePainter`).

## Workspace Packages

| Package | Path | Description |
| --- | --- | --- |
| `projected` | [`packages/projected`](packages/projected/pubspec.yaml) | Headless projection engine, `ProjectedStateInterface`, `ProjectedIntentInterface`, `PlatformTarget` / 5-tier `WindowClass`, `InteractiveBoundary`, `ProjectedSurface`, `ProjectedThemePack`, value-equatable `ComposedProjector`, and pack-agnostic `Projected*` components |
| `projected_chronos` | [`packages/projected_chronos`](packages/projected_chronos/pubspec.yaml) | Flagship high-density telemetry design system (`LCARS`, `Tokyo Night`, `Catppuccin Mocha`, `Solarized Dark`, `Phosphor 84`), bracket borders, `LcarsScaffold`, and Chronos components |
| `projected_benchmark` | [`packages/projected_benchmark`](packages/projected_benchmark/pubspec.yaml) | Reusable benchmarking harness and UI/X performance testbed for `projected` theme packs and Flutter apps |
| `projected_m3` | [`packages/projected_m3`](packages/projected_m3/pubspec.yaml) | Material 3 projections, `M3ColorScheme`, `M3ProjectionMatrix`, `m3ThemePack`, `ColorScheme.toM3Tokens()`, and M3 components over `material_ui` |
| `projected_cupertino` | [`packages/projected_cupertino`](packages/projected_cupertino/pubspec.yaml) | Apple HIG Cupertino projections, `CupertinoTokens`, `cupertinoThemePack`, `CupertinoThemeData.toCupertinoTokens()`, and Cupertino components over `cupertino_ui` |
| `projected_cli` | [`packages/projected_cli`](packages/projected_cli/pubspec.yaml) | Pure-Dart CLI (`init`, `import`, `create-pack`, `benchmark`) |
| `example` | [`apps/example`](apps/example/pubspec.yaml) | Multi-suite gallery showcasing Material 3, Cupertino, Chronos, Neo-Brutalist, and custom theme packs side-by-side |

## Quickstart

Prerequisites: Dart `^3.14.0` and Flutter `>=3.50.0`.

```bash
dart pub get
dart run melos bootstrap
```

Run the example gallery app:

```bash
flutter run -d chrome --target apps/example/lib/main.dart
```

Scaffold a custom `ProjectedThemePack` with `projected_cli`:

```bash
dart run packages/projected_cli/bin/projected.dart create-pack arcade_ops -o lib/theme_packs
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
- Contribution guidelines and security reporting live in [`CONTRIBUTING.md`](CONTRIBUTING.md) and [`SECURITY.md`](SECURITY.md).
- GitHub Actions workflows under `.github/workflows/` run on `ubuntu-latest`: [`ci.yml`](.github/workflows/ci.yml) (analysis, formatting, invariants, tests, web build), [`pr-policy.yml`](.github/workflows/pr-policy.yml) (branch and review policy via [`Milestones-Media-Group-LLC/gitops-public`](https://github.com/Milestones-Media-Group-LLC/gitops-public)), [`release.yml`](.github/workflows/release.yml) (Melos lockstep `version`, changelog, and `vX.Y.Z` tagging), and [`publish.yml`](.github/workflows/publish.yml) (tag-triggered OIDC `melos publish` to `pub.dev`).
