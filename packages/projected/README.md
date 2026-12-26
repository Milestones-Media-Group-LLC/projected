# projected

Core headless state-projection engine for Flutter design systems.

`projected` separates interaction state resolution (`InteractiveBoundary`), deterministic visual computation (`Projector<TTokens, TState>`), and rendering (`ProjectedSurface` and `ProjectedSurfacePainter`), without importing Material or Cupertino.

## Features

- Generic `ProjectedStateInterface`, `ProjectedIntentInterface`, and `ProjectionMatrix` contracts.
- `InteractiveBoundary` for unified pointer, keyboard, focus, hover, press, and disabled state resolution.
- `ProjectedSurface` and `ProjectedSurfacePainter` for rendering `SurfaceProjection` and `TextProjection` outputs.
- Fluent `Projector` pipeline extensions and `PlatformTarget` / `WindowClass` helpers.
- Pure headless core: depends only on `package:flutter/widgets.dart`, `package:flutter/foundation.dart`, and Dart SDK libraries.

## Installation

```yaml
dependencies:
  projected: ^0.1.0
```

## Design System Suites

- [`projected_m3`](https://pub.dev/packages/projected_m3): Material 3 state projections and components.
- [`projected_cupertino`](https://pub.dev/packages/projected_cupertino): Apple HIG Cupertino state projections and components.
- [`projected_chronos`](https://pub.dev/packages/projected_chronos): High-density telemetry design system and LCARS scaffold.
- [`projected_cli`](https://pub.dev/packages/projected_cli): W3C design token compiler and component template CLI.

## License

See the `LICENSE` file in the package root for license terms.
