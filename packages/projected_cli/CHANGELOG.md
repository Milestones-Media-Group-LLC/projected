# Changelog

## 0.1.0

- Adds `projected benchmark`: scaffolds (`--init`), runs `flutter test --tags benchmark` with optional best-of-N aggregation (`--runs`), saves JSON baselines (`--save`), and gates p50/p95/ns-per-op regressions (`--compare`, `--max-regression`).
- Adds `create-pack` theme pack scaffolding.

- Initial release of `projected_cli`.
- Includes `init`, `import` (W3C design token JSON to typed Dart code), and `add` commands with strict validation and `dart_style` v3 formatting.
