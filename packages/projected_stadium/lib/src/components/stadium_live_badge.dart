import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../pack/stadium_pack_lookup.dart';
import '../pack/stadium_slots.dart';

/// Displays stream/ingest/replay connectivity with broadcast contrast and
/// screen-reader `liveRegion` semantics on urgent states.
class StadiumLiveBadge extends StatelessWidget {
  final StadiumLiveStatus status;
  final String? label;
  final String? detail;
  final String? semanticLabel;
  final ProjectedThemePack? pack;

  const StadiumLiveBadge({
    super.key,
    required this.status,
    this.label,
    this.detail,
    this.semanticLabel,
    this.pack,
  });

  @override
  Widget build(BuildContext context) {
    final ProjectedThemePack activePack = resolveStadiumPackForSlot(
      context,
      pack: pack,
      requiredSlot: StadiumSlots.liveStatus,
    );
    final SurfaceProjection projection = activePack.project<StadiumLiveStatus>(
      StadiumSlots.liveStatus,
      status,
      platformTarget: ProjectedPlatformScope.maybeOf(context),
    );
    final String effectiveLabel = label ?? status.defaultLabel;
    final String effectiveSemantics =
        semanticLabel ??
        (detail != null ? '$effectiveLabel $detail' : effectiveLabel);

    final Color indicatorColor =
        projection.contentColor ?? const Color(0xFFFFFFFF);
    final TextStyle baseStyle =
        projection.textStyle ??
        TextStyle(
          color: indicatorColor,
          fontSize: 11.0,
          fontWeight: FontWeight.w800,
        );

    return Semantics(
      container: true,
      liveRegion:
          status == StadiumLiveStatus.live || status == StadiumLiveStatus.error,
      label: effectiveSemantics,
      child: ExcludeSemantics(
        child: activePack.wrapSurfaceChrome(
          context,
          slot: StadiumSlots.liveStatus,
          projection: projection,
          state: status,
          child: ProjectedSurface.flat(
            projection: projection,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  width: 8.0,
                  height: 8.0,
                  decoration: BoxDecoration(
                    color: indicatorColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6.0),
                Text(effectiveLabel, style: baseStyle),
                if (detail != null) ...<Widget>[
                  const SizedBox(width: 6.0),
                  Text(
                    detail!,
                    style: baseStyle.copyWith(
                      fontWeight: FontWeight.w600,
                      color: indicatorColor.withAlpha(215),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
