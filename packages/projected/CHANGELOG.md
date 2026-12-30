# Changelog

## 0.1.1

- Added `homepage` metadata for `pub.dev` discovery.
- Updated repository documentation and open-source workflow hardening.

## 0.1.0

- Initial release of the headless `projected` state-projection engine.
- Includes `ProjectedStateInterface`, `ProjectedIntentInterface`, `ProjectionMatrix`, `PlatformTarget`, `InteractiveBoundary`, `ProjectedSurface`, `ProjectedSurfacePainter`, and fluent `Projector` pipeline extensions.
- Adds headless overlays: `showProjectedModal` and `showProjectedSheet` (left, right, or bottom edge).
- Adds `InteractiveBoundary.minTapTargetSize`, which grows the hit area to a minimum size without resizing the child.
