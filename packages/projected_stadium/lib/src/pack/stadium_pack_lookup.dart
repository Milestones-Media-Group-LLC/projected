import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../pack/stadium_slots.dart';
import '../pack/stadium_theme_pack.dart';
import '../tokens/stadium_tokens.dart';

/// Resolves the active [ProjectedThemePack] if it registers [requiredSlot],
/// otherwise falls back to the default dark [StadiumPreset.nightStadium] pack.
ProjectedThemePack resolveStadiumPackForSlot(
  BuildContext context, {
  ProjectedThemePack? pack,
  required ProjectedSlot<ProjectedStateInterface> requiredSlot,
}) {
  final ProjectedThemePack? candidate =
      pack ?? ProjectedThemePackScope.maybeOf(context);
  if (candidate != null && candidate.hasSlot(requiredSlot)) {
    return candidate;
  }
  return stadiumThemePackPreset(StadiumPreset.nightStadium);
}

/// Resolves [StadiumTokens] from an explicit [pack] override, then the nearest
/// [ProjectedThemePackScope], or falls back to [StadiumTokens.nightStadium].
StadiumTokens resolveStadiumTokens(
  BuildContext context, {
  ProjectedThemePack? pack,
}) {
  return pack?.tokensAs<StadiumTokens>() ??
      ProjectedThemePackScope.maybeTokensOf<StadiumTokens>(context) ??
      StadiumTokens.nightStadium;
}

/// Resolves [StadiumPackExtension] from an explicit [pack] override, then the
/// nearest [ProjectedThemePackScope], or falls back to default metrics.
StadiumPackExtension resolveStadiumExtension(
  BuildContext context, {
  ProjectedThemePack? pack,
}) {
  return pack?.extension<StadiumPackExtension>() ??
      ProjectedThemePackScope.extensionOf<StadiumPackExtension>(context) ??
      const StadiumPackExtension();
}
