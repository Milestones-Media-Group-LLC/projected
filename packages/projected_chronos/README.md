# projected_chronos

High-density telemetry design system and LCARS scaffold built on [`projected`](https://pub.dev/packages/projected), with zero Material or Cupertino dependencies.

## Features

- Curated telemetry token palettes (`LCARS`, `Tokyo Night`, `Catppuccin Mocha`, `Solarized Dark`, `Phosphor 84`) via `ChronosTokens`.
- Custom `ChronosBracketBorder`, `ChronosPainter`, `LcarsElbowPainter`, and `LcarsScaffold`.
- Pure projectors and controls: `ChronosButton`, `ChronosPanel`, `ChronosSwitch`, `ChronosCheckbox`, `ChronosRadio`, `ChronosSlider`, and `ChronosTextField`.
- Pure widgets-layer implementation: imports only `projected` and `package:flutter/widgets.dart`.

## Installation

```yaml
dependencies:
  projected: ^0.1.0
  projected_chronos: ^0.1.0
```

## Usage

```dart
import 'package:projected_chronos/projected_chronos.dart';
```

Use `ChronosTokens`, `LcarsScaffold`, and Chronos projected controls directly in any Flutter widget tree without Material or Cupertino overhead.

## License

See the `LICENSE` file in the package root for license terms.
