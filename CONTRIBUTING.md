# Contributing to `projected`

Thank you for contributing!

## Prerequisites

- Dart SDK `>= 3.14.0`
- Flutter SDK (stable channel)

## Branch & PR Flow

- Target **`integration`** for all feature, fix, docs, and chore pull requests.
- `main` accepts only promotion PRs from `integration` (or hotfix branches).
- `integration` uses linear rebase history; `main` uses merge commits.
- External pull requests require maintainer review before merging (enforced by
  `pr-policy.yml`).

## Before Opening a PR

Run the workspace verification gate from the repository root:

```sh
flutter pub get
dart analyze --fatal-infos
dart run melos run format:check
dart run melos run lint:invariants
dart run melos run test
```

If you touch performance-sensitive code, you can also run the benchmark suite:

```sh
dart run melos run benchmark
```

## Architectural Invariants

The `lint:invariants` check enforces `INV-01..INV-08` across all packages:
- `projected`, `projected_chronos`, `projected_stadium`, and
  `projected_benchmark` stay free of Material/Cupertino imports.
- `projected_cli` stays pure Dart (no `package:flutter/` imports).
- Theme suites (`projected_m3`, `projected_cupertino`, `projected_chronos`,
  `projected_stadium`) do not cross-import one another.
- Root `VERSION` matches every workspace `pubspec.yaml` version.
