import 'package:flutter/widgets.dart';

import '../intents/standard_intents.dart';
import '../pack/projected_slot.dart';
import '../pack/projected_theme_pack.dart';
import '../pack/projected_theme_pack_scope.dart';
import '../platform/platform_target.dart';
import '../platform/projected_platform_scope.dart';
import '../primitives/interactive_boundary.dart';
import '../primitives/projected_surface.dart';
import '../projections/surface_projection.dart';
import '../state/standard_interaction_phase.dart';

/// Pack-agnostic binary toggle switch resolved from [ProjectedThemePackScope].
class ProjectedSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;
  final ProjectedThemePack? pack;

  const ProjectedSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.semanticLabel,
    this.pack,
  });

  @override
  Widget build(BuildContext context) {
    final ProjectedThemePack activePack =
        pack ?? ProjectedThemePackScope.of(context);
    final PlatformTarget? platformTarget = ProjectedPlatformScope.maybeOf(
      context,
    );
    final Duration effectiveDuration = activePack.motion.resolveDuration(
      context,
    );

    final ProjectedSlot<InteractionPhase> trackSlot = value
        ? ProjectedSlots.switchTrackSelected
        : ProjectedSlots.switchTrackUnselected;
    final ProjectedSlot<InteractionPhase> thumbSlot = value
        ? ProjectedSlots.switchThumbSelected
        : ProjectedSlots.switchThumbUnselected;

    final ProjectedSlotResolver<InteractionPhase> trackResolver = activePack
        .resolve<InteractionPhase>(trackSlot, platformTarget: platformTarget);
    final ProjectedSlotResolver<InteractionPhase> thumbResolver = activePack
        .resolve<InteractionPhase>(thumbSlot, platformTarget: platformTarget);

    return Semantics(
      container: true,
      toggled: value,
      enabled: onChanged != null,
      label: semanticLabel,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        stateResolver: (Set<WidgetState> states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        onIntent: (StandardIntent intent) {
          if (intent is TapIntent) {
            onChanged?.call(!value);
          }
        },
        builder:
            (
              BuildContext context,
              InteractionPhase state,
              IntentDispatcher<StandardIntent>? dispatch,
            ) {
              final SurfaceProjection trackProjection = trackResolver.project(
                state,
              );
              final SurfaceProjection thumbProjection = thumbResolver.project(
                state,
              );

              final Widget? customSwitch = activePack
                  .buildPart<ProjectedSwitchLayoutData>(
                    ProjectedParts.switchLayout,
                    context,
                    ProjectedSwitchLayoutData(
                      selected: value,
                      phase: state,
                      trackProjection: trackProjection,
                      thumbProjection: thumbProjection,
                      duration: effectiveDuration,
                      curve: activePack.motion.curve,
                    ),
                  );

              final Widget inner =
                  customSwitch ??
                  ProjectedSurface(
                    projection: trackProjection,
                    child: SizedBox(
                      width: 50,
                      height: 28,
                      child: Stack(
                        alignment: Alignment.center,
                        children: <Widget>[
                          AnimatedPositioned(
                            duration: effectiveDuration,
                            curve: activePack.motion.curve,
                            left: value ? 24 : 4,
                            width: 20,
                            height: 20,
                            child: ProjectedSurface(
                              projection: thumbProjection,
                              child: const SizedBox.expand(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );

              return activePack.wrapSurfaceChrome(
                context,
                slot: trackSlot,
                projection: trackProjection,
                state: state,
                child: inner,
              );
            },
      ),
    );
  }
}
