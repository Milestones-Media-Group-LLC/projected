# projected_cli

Pure-Dart CLI and W3C design token compiler for the [`projected`](https://pub.dev/packages/projected) UI engine.

## Features

- `projected init`: scaffolds a default `projected.yaml` configuration file.
- `projected import <tokens.json> -o <dir>`: parses W3C design token JSON (`TokenMetadata`) and emits typed Dart models (`app_tokens.g.dart`) via `TokenEmitter`.
- `projected add <component> -o <dir>`: ejects headless component templates into your project.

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

## License

See the `LICENSE` file in the package root for license terms.
