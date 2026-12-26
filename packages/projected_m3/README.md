# projected_m3

Material 3 state-projected tokens, projectors, and components built on [`projected`](https://pub.dev/packages/projected).

## Features

- `M3ColorScheme`, `M3Elevation`, and `ColorScheme.toM3Tokens()` theme adapter.
- `M3ProjectionMatrix` for cached state-to-surface projections.
- Pure projector functions and components for `M3Button`, `M3ButtonGroup`, `M3TextField`, `M3Switch`, `M3Checkbox`, `M3Radio`, and `M3Slider`.

## Installation

```yaml
dependencies:
  projected: ^0.1.0
  projected_m3: ^0.1.0
```

## Usage

```dart
import 'package:flutter/material.dart';
import 'package:projected_m3/projected_m3.dart';
```

Convert a Flutter `ColorScheme` with `Theme.of(context).colorScheme.toM3Tokens()` and render projected Material 3 components such as `M3Button.filled(...)`, `M3Switch(...)`, or `M3TextField(...)`.

## License

See the `LICENSE` file in the package root for license terms.
