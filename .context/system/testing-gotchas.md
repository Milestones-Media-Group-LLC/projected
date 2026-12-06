# Testing & Operational Gotchas

Captured engineering lessons for contributors and agents working in `projected`:

1. **`InteractiveBoundary` Single-Gesture Ownership:**
   - [`InteractiveBoundary`](../../packages/projected/lib/src/primitives/interactive_boundary.dart) wraps `builder(...)` in a `FocusableActionDetector` and a `GestureDetector(behavior: HitTestBehavior.opaque)` that tracks `WidgetState.pressed` and emits `TapIntent` through `onIntent`.
   - **Rule:** Never place an inner `GestureDetector(onTap: ...)` inside `InteractiveBoundary.builder` for tap-driven components (Buttons, Switches, Checkboxes, Radios, TextFields); an inner `GestureDetector` wins the gesture arena and prevents `InteractiveBoundary` from updating `WidgetState.pressed` or firing `onIntent`. Only drag-based components (Sliders) keep an inner horizontal drag detector.

2. **Pure Dart (`projected_cli`) vs Flutter Tests (`melos run test`):**
   - [`packages/projected_cli`](../../packages/projected_cli/pubspec.yaml) is a pure Dart package with no `flutter` or `flutter_test` dependency (`INV-03`). Running `flutter test` inside `projected_cli` fails.
   - **Rule:** Use `dart run melos run test` (which separates `test:dart` via `--no-depends-on="flutter_test"` and `test:flutter` via `--depends-on="flutter_test"`).

3. **Golden Screenshot Tests & Host Platform:**
   - [`apps/example/test/screenshot_test.dart`](../../apps/example/test/screenshot_test.dart) compares rasterized golden PNGs checked in under `apps/example/test/screenshots/`. Font rasterization differs subtly across OS platforms.
   - **Rule:** Golden tests are tagged `@Tags(['golden'])` and excluded from default Linux CI (`--exclude-tags golden`). Always reset `tester.view` overrides with `addTearDown` so test viewports do not leak into subsequent tests.

4. **`dart_style` v3 `DartFormatter` Signature:**
   - With `dart_style: ^3.0.0`, `DartFormatter()` requires `languageVersion:` explicitly. [`TokenEmitter`](../../packages/projected_cli/lib/src/generator/token_emitter.dart) passes `DartFormatter(languageVersion: DartFormatter.latestLanguageVersion)`.

5. **CLI Test Working Directory Isolation:**
   - [`packages/projected_cli/test/cli_test.dart`](../../packages/projected_cli/test/cli_test.dart) executes the CLI against a fresh `Directory.systemTemp.createTempSync(...)` directory and cleans it up in `tearDown` so tests never pollute the package tree with temporary `projected.yaml` or `test_out/` files.
