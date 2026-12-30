# Changelog

## 0.1.1

- Added `homepage` metadata for `pub.dev` discovery.

## 0.1.0

- Adds `projected benchmark`: scaffolds (`--init`), runs `flutter test --tags benchmark` with optional best-of-N aggregation (`--runs`), saves JSON baselines (`--save`), and gates p50/p95/ns-per-op regressions (`--compare`, `--max-regression`).
- Adds `create-pack` theme pack scaffolding.

- Initial release of `projected_cli`.
- Includes `init`, `import` (W3C design token JSON to typed Dart code), `create-pack`, and `benchmark` commands with strict validation and `dart_style` v3 formatting.
- Removed stubbed `add` command ahead of Wave 3 publication.
