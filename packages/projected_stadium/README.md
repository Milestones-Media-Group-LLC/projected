# projected_stadium

Sports-focused high-contrast state-projected theme pack for sideline, broadcast, and film-review apps, built on [`projected`](https://pub.dev/packages/projected).

## Features

- `StadiumTokens` and `StadiumThemePack` implementing `ProjectedThemePack`
- High-contrast stadium components: `StadiumLiveBadge`, `StadiumOdkSelector`, `StadiumPlayTagButton`, `StadiumScoreboardStrip`, and `StadiumTallyBadge`
- Pure Flutter (`widgets.dart`) with zero Material or Cupertino dependencies

## Usage

```dart
import 'package:projected/projected.dart';
import 'package:projected_stadium/projected_stadium.dart';

ProjectedThemePackScope(
  pack: StadiumThemePack.dark(),
  child: const StadiumLiveBadge(label: 'LIVE'),
);
```
