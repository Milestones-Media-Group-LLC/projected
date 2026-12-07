import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../pack/stadium_pack_lookup.dart';
import '../pack/stadium_slots.dart';

/// Displays broadcast camera tally status (`IDLE`, `PVW`, `PGM`, `REC`) with
/// tabular figures and urgent `liveRegion` announcements.
class StadiumTallyBadge extends StatelessWidget {
  final StadiumTallyState state;
  final String? channel;
  final String? label;
  final String? semanticLabel;
  final ProjectedThemePack? pack;

  const StadiumTallyBadge({
    super.key,
    required this.state,
    this.channel,
    this.label,
    this.semanticLabel,
    this.pack,
  });

  @override
  Widget build(BuildContext context) {
    final ProjectedThemePack activePack = resolveStadiumPackForSlot(
      context,
      pack: pack,
      requiredSlot: StadiumSlots.tallyIndicator,
    );
    final SurfaceProjection projection = activePack.project<StadiumTallyState>(
      StadiumSlots.tallyIndicator,
      state,
      platformTarget: ProjectedPlatformScope.maybeOf(context),
    );
    final String effectiveLabel = label ?? state.defaultLabel;
    final String effectiveSemantics =
        semanticLabel ??
        (channel != null ? '${channel!} $effectiveLabel' : effectiveLabel);

    final Color contentColor =
        projection.contentColor ?? const Color(0xFFFFFFFF);
    final TextStyle baseStyle =
        projection.textStyle ??
        TextStyle(
          color: contentColor,
          fontSize: 11.0,
          fontWeight: FontWeight.w900,
        );
    final bool isRecording = state == StadiumTallyState.recording;

    return Semantics(
      container: true,
      liveRegion:
          state == StadiumTallyState.program ||
          state == StadiumTallyState.recording,
      label: effectiveSemantics,
      child: ExcludeSemantics(
        child: activePack.wrapSurfaceChrome(
          context,
          slot: StadiumSlots.tallyIndicator,
          projection: projection,
          state: state,
          child: ProjectedSurface.flat(
            projection: projection,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  width: 8.0,
                  height: 8.0,
                  decoration: BoxDecoration(
                    color: contentColor,
                    shape: isRecording ? BoxShape.circle : BoxShape.rectangle,
                    borderRadius: isRecording
                        ? null
                        : BorderRadius.circular(2.0),
                  ),
                ),
                if (channel != null) ...<Widget>[
                  const SizedBox(width: 6.0),
                  Text(
                    channel!,
                    style: baseStyle.copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
                const SizedBox(width: 6.0),
                Text(effectiveLabel, style: baseStyle),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
