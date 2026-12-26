# projected_cli

Pure-Dart CLI and W3C design token compiler for the [`projected`](https://pub.dev/packages/projected) UI engine.

## Features

- `projected init`: scaffolds a default `projected.yaml` configuration file.
- `projected import <tokens.json> -o <dir>`: parses W3C design token JSON (`TokenMetadata`) and emits typed Dart models (`app_tokens.g.dart`) via `TokenEmitter`.
- `projected add <component> -o <dir>`: ejects headless component templates into your project.
- `projected create-pack <name>`: scaffolds a custom `ProjectedThemePack` (tokens, projectors, part builders).
- `projected benchmark`: runs your `projected_benchmark` UI/X suite, saves JSON baselines, and gates regressions in CI.

## Installation

Activate globally:

```bash
dart pub global activate projected_cli
```

Or add as a dev dependency:

```yaml
dev_dependencies:
  projected_cli: ^0.1.0
```

## Usage

```bash
projected init
projected import tokens.json -o lib/tokens
projected add button -o lib/ui
```

## Benchmarking Your UI/X

`projected benchmark` wraps [`projected_benchmark`](https://pub.dev/packages/projected_benchmark) (add it to your app's `dev_dependencies`). Child `flutter test` output goes to stderr, so stdout is clean Markdown you can pipe into `$GITHUB_STEP_SUMMARY`.

```bash
projected benchmark --init                       # scaffold test/projected_benchmark_test.dart
projected benchmark                              # flutter test --tags benchmark + Markdown summary
projected benchmark --save benchmark.json        # persist a JSON baseline
projected benchmark --compare benchmark.json --max-regression 15%
```

| Option | Default | Purpose |
| --- | --- | --- |
| `--dir`, `-d` | `.` | Flutter app root |
| `--metric` | `p50` | Gate metric: `p50`, `p95`, or `ns-per-op` |
| `--max-regression` | `15%` | Allowed slowdown (`15%`, `15`, or `0.15`) |
| `--runs` | `1` | Number of runs; keeps the fastest entry per benchmark |
| `--flutter` | `flutter` | Flutter executable (e.g. `fvm flutter`) |

Exit codes: `0` pass, `1` regression, `65` no report emitted, `66` baseline missing, `73` `--init` target exists; `flutter test` failures propagate their exit code. Reports are recovered from `BenchmarkReport.emit()` lines in test output.

## License

See the `LICENSE` file in the package root for license terms.
