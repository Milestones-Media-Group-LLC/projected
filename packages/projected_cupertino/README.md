# projected_cupertino

Apple HIG Cupertino state-projected tokens, projectors, and components built on [`projected`](https://pub.dev/packages/projected).

## Features

- `CupertinoTokens` and `CupertinoThemeData.toCupertinoTokens()` theme adapter.
- Pure Cupertino projector functions for buttons, surfaces, switches, checkboxes, radios, sliders, and text fields.
- Ready-to-use components: `CupertinoProjectedButton`, `CupertinoProjectedSurface`, `CupertinoProjectedSwitch`, `CupertinoProjectedCheckbox`, `CupertinoProjectedRadio`, `CupertinoProjectedSlider`, and `CupertinoProjectedTextField`.

## Installation

```yaml
dependencies:
  projected: ^0.1.0
  projected_cupertino: ^0.1.0
```

## Usage

```dart
import 'package:flutter/cupertino.dart';
import 'package:projected_cupertino/projected_cupertino.dart';
```

Bridge your active Cupertino theme with `CupertinoTheme.of(context).toCupertinoTokens()` and compose projected Cupertino controls.

## License

See the `LICENSE` file in the package root for license terms.
