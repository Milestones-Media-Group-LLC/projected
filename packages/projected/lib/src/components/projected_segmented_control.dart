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

@immutable
/// Option descriptor for a single segment inside [ProjectedSegmentedControl].
class ProjectedSegment<T> {
  final T value;
  final Widget label;
  final Widget? icon;
  final String? semanticLabel;

  const ProjectedSegment({
    required this.value,
    required this.label,
    this.icon,
    this.semanticLabel,
  });
}

/// Pack-agnostic segmented option selector resolved from [ProjectedThemePackScope].
class ProjectedSegmentedControl<T> extends StatelessWidget {
  final List<ProjectedSegment<T>> segments;
  final T selected;
  final ValueChanged<T>? onChanged;
  final String? semanticLabel;
  final ProjectedThemePack? pack;

  const ProjectedSegmentedControl({
    super.key,
    required this.segments,
    required this.selected,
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

    final ProjectedSlot<InteractionPhase> trackSlot =
        activePack.hasSlot(ProjectedSlots.segmentTrack)
        ? ProjectedSlots.segmentTrack
        : (activePack.hasSlot(ProjectedSlots.panel)
              ? ProjectedSlots.panel
              : ProjectedSlots.surface);
    final ProjectedSlot<InteractionPhase> selectedSlot =
        activePack.hasSlot(ProjectedSlots.segmentSelected)
        ? ProjectedSlots.segmentSelected
        : (activePack.hasSlot(ProjectedSlots.buttonSelected)
              ? ProjectedSlots.buttonSelected
              : ProjectedSlots.buttonPrimary);
    final ProjectedSlot<InteractionPhase> unselectedSlot =
        activePack.hasSlot(ProjectedSlots.segmentUnselected)
        ? ProjectedSlots.segmentUnselected
        : (activePack.hasSlot(ProjectedSlots.buttonGhost)
              ? ProjectedSlots.buttonGhost
              : ProjectedSlots.buttonPrimary);

    final SurfaceProjection trackProjection = activePack
        .project<InteractionPhase>(
          trackSlot,
          onChanged == null ? InteractionPhase.disabled : InteractionPhase.idle,
          platformTarget: platformTarget,
        );
    final ProjectedSlotResolver<InteractionPhase> selectedResolver = activePack
        .resolve<InteractionPhase>(
          selectedSlot,
          platformTarget: platformTarget,
        );
    final ProjectedSlotResolver<InteractionPhase> unselectedResolver =
        activePack.resolve<InteractionPhase>(
          unselectedSlot,
          platformTarget: platformTarget,
        );

    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: semanticLabel,
      child: activePack.wrapSurfaceChrome(
        context,
        slot: trackSlot,
        projection: trackProjection,
        state: onChanged == null
            ? InteractionPhase.disabled
            : InteractionPhase.idle,
        child: ProjectedSurface.flat(
          projection: trackProjection,
          child: Wrap(
            spacing: 4.0,
            runSpacing: 4.0,
            children: <Widget>[
              for (final ProjectedSegment<T> segment in segments)
                _buildSegment(
                  activePack: activePack,
                  segment: segment,
                  isSelected: segment.value == selected,
                  slot: segment.value == selected
                      ? selectedSlot
                      : unselectedSlot,
                  resolver: segment.value == selected
                      ? selectedResolver
                      : unselectedResolver,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSegment({
    required ProjectedThemePack activePack,
    required ProjectedSegment<T> segment,
    required bool isSelected,
    required ProjectedSlot<InteractionPhase> slot,
    required ProjectedSlotResolver<InteractionPhase> resolver,
  }) {
    return Semantics(
      container: true,
      button: true,
      inMutuallyExclusiveGroup: true,
      selected: isSelected,
      enabled: onChanged != null,
      label: segment.semanticLabel,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        stateResolver: (Set<WidgetState> states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        onIntent: (StandardIntent intent) {
          if (intent is TapIntent && !isSelected) {
            onChanged?.call(segment.value);
          }
        },
        builder:
            (
              BuildContext context,
              InteractionPhase state,
              IntentDispatcher<StandardIntent>? dispatch,
            ) {
              final SurfaceProjection projection = resolver.project(state);
              return activePack.wrapSurfaceChrome(
                context,
                slot: slot,
                projection: projection,
                state: state,
                child: ProjectedSurface(
                  projection: projection,
                  child: ExcludeSemantics(
                    excluding: segment.semanticLabel != null,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        if (segment.icon != null) ...<Widget>[
                          IconTheme(
                            data: IconThemeData(
                              color: projection.contentColor,
                              size: 14,
                            ),
                            child: segment.icon!,
                          ),
                          const SizedBox(width: 6),
                        ],
                        DefaultTextStyle(
                          style: projection.textStyle ?? const TextStyle(),
                          child: segment.label,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
      ),
    );
  }
}
