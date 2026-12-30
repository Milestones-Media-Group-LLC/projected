# Verification Commands & Quality Gates

All workspace checks run from the repository root using Dart Pub Workspaces and Melos 8.

## Standard Verification Gate

```bash
dart pub get
dart run melos bootstrap
dart analyze --fatal-infos
dart run melos run format:check
dart run melos run lint:invariants
dart run melos run test
```

If `go-task` is installed locally, `task check` executes `analyze`, `format:check`, `lint:invariants`, and `test`.

## Script Breakdown (`pubspec.yaml` & `Taskfile.yml`)

| Command | Scope | Notes |
| --- | --- | --- |
| `dart analyze --fatal-infos` | Entire workspace + `tool/` | Enforces `strict-casts`, `strict-inference`, `strict-raw-types` |
| `dart run melos run format:check` | `packages/`, `apps/`, `tool/` | Runs `dart format --output=none --set-exit-if-changed` |
| `dart run melos run lint:invariants` | `packages/`, `tool/`, repo root | Runs [`tool/lint_invariants.dart`](../../tool/lint_invariants.dart) (`INV-01..INV-08`) |
| `dart run melos run test:dart` | Pure Dart packages (`projected_cli`) | Runs `dart test` where `flutter_test` is not a dependency |
| `dart run melos run test:flutter` | Flutter packages & `apps/example` | Runs `flutter test --exclude-tags golden,benchmark` |
| `dart run melos run test` | Full test suite (non-golden, non-benchmark) | Chains `test:dart` and `test:flutter` |
| `dart run melos run benchmark` | `packages/projected_benchmark` | Runs `flutter test --tags benchmark --reporter expanded` |
| `dart run melos run test:goldens` | `apps/example` golden tests | Runs `flutter test --tags golden` |
| `flutter build web` (in `apps/example`) | Flutter Web build | Verifies gallery web compilation |
