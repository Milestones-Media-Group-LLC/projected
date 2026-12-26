import 'package:flutter/widgets.dart';

import '../intents/standard_intents.dart';
import '../pack/projected_slot.dart';
import '../pack/projected_theme_pack.dart';
import '../pack/projected_theme_pack_scope.dart';
import '../platform/projected_platform_scope.dart';
import '../primitives/interactive_boundary.dart';
import '../primitives/projected_surface.dart';
import '../projections/surface_projection.dart';
import '../state/standard_interaction_phase.dart';

/// Pack-agnostic single-choice radio control resolved from [ProjectedThemePackScope].
class ProjectedRadio<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final String? semanticLabel;
  final ProjectedThemePack? pack;

  const ProjectedRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.semanticLabel,
    this.pack,
  });

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final ProjectedThemePack activePack =
        pack ?? ProjectedThemePackScope.of(context);
    final Duration effectiveDuration = activePack.motion.resolveDuration(
      context,
    );
    final ProjectedSlot<InteractionPhase> slot = _selected
        ? ProjectedSlots.radioSelected
        : ProjectedSlots.radioUnselected;
    final ProjectedSlotResolver<InteractionPhase> resolver = activePack
        .resolve<InteractionPhase>(
          slot,
          platformTarget: ProjectedPlatformScope.maybeOf(context),
        );

    return Semantics(
      container: true,
      inMutuallyExclusiveGroup: true,
      checked: _selected,
      enabled: onChanged != null,
      label: semanticLabel,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        stateResolver: (Set<WidgetState> states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        onIntent: (StandardIntent intent) {
          if (intent is TapIntent && !_selected) {
            onChanged?.call(value);
          }
        },
        builder:
            (
              BuildContext context,
              InteractionPhase state,
              IntentDispatcher<StandardIntent>? dispatch,
            ) {
              final SurfaceProjection projection = resolver.project(state);
              final Widget? customIndicator = activePack
                  .buildPart<ProjectedRadioIndicatorData>(
                    ProjectedParts.radioIndicator,
                    context,
                    ProjectedRadioIndicatorData(
                      selected: _selected,
                      phase: state,
                      projection: projection,
                      duration: effectiveDuration,
                      curve: activePack.motion.curve,
                    ),
                  );

              final Widget indicator =
                  customIndicator ??
                  Center(
                    child: AnimatedContainer(
                      duration: effectiveDuration,
                      curve: activePack.motion.curve,
                      width: _selected ? 10 : 0,
                      height: _selected ? 10 : 0,
                      decoration: BoxDecoration(
                        color: projection.contentColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  );

              return activePack.wrapSurfaceChrome(
                context,
                slot: slot,
                projection: projection,
                state: state,
                child: ProjectedSurface(
                  projection: projection,
                  child: SizedBox(width: 22, height: 22, child: indicator),
                ),
              );
            },
      ),
    );
  }
}
