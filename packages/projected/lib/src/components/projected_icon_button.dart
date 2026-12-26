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

/// Pack-agnostic compact icon button resolved from [ProjectedThemePackScope].
class ProjectedIconButton extends StatelessWidget {
  final Widget icon;
  final VoidCallback? onPressed;
  final bool selected;
  final bool danger;
  final Size minSize;
  final InteractionPhase? explicitState;
  final String? semanticLabel;
  final ProjectedSlot<InteractionPhase>? slot;
  final ProjectedThemePack? pack;

  const ProjectedIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.selected = false,
    this.danger = false,
    this.minSize = const Size(40, 40),
    this.explicitState,
    this.semanticLabel,
    this.slot,
    this.pack,
  });

  ProjectedSlot<InteractionPhase> _resolveEffectiveSlot(
    ProjectedThemePack activePack,
  ) {
    if (slot != null) return slot!;
    if (danger && activePack.hasSlot(ProjectedSlots.iconButtonDanger)) {
      return ProjectedSlots.iconButtonDanger;
    }
    if (selected && activePack.hasSlot(ProjectedSlots.iconButtonSelected)) {
      return ProjectedSlots.iconButtonSelected;
    }
    if (activePack.hasSlot(ProjectedSlots.iconButton)) {
      return ProjectedSlots.iconButton;
    }
    return ProjectedSlots.buttonPrimary;
  }

  @override
  Widget build(BuildContext context) {
    final ProjectedThemePack activePack =
        pack ?? ProjectedThemePackScope.of(context);
    final ProjectedSlot<InteractionPhase> effectiveSlot = _resolveEffectiveSlot(
      activePack,
    );
    final ProjectedSlotResolver<InteractionPhase> resolver = activePack
        .resolve<InteractionPhase>(
          effectiveSlot,
          platformTarget: ProjectedPlatformScope.maybeOf(context),
        );

    final bool isEnabled = explicitState != null
        ? explicitState!.isInteractive
        : onPressed != null;

    return Semantics(
      container: true,
      button: true,
      selected: selected,
      enabled: isEnabled,
      label: semanticLabel,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        explicitState: explicitState,
        stateResolver: (Set<WidgetState> states) =>
            InteractionPhase.resolve(states, disabled: onPressed == null),
        onIntent: (StandardIntent intent) {
          if (intent is TapIntent) {
            onPressed?.call();
          }
        },
        builder:
            (
              BuildContext context,
              InteractionPhase state,
              IntentDispatcher<StandardIntent>? dispatch,
            ) {
              final SurfaceProjection projection = resolver.project(state);

              final Widget surface = ProjectedSurface(
                projection: projection,
                child: ExcludeSemantics(
                  excluding: semanticLabel != null,
                  child: Center(
                    widthFactor: 1.0,
                    heightFactor: 1.0,
                    child: IconTheme(
                      data: IconThemeData(
                        color: projection.contentColor,
                        size: 18,
                      ),
                      child: icon,
                    ),
                  ),
                ),
              );

              return ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: minSize.width,
                  minHeight: minSize.height,
                ),
                child: activePack.wrapSurfaceChrome(
                  context,
                  slot: effectiveSlot,
                  projection: projection,
                  state: state,
                  child: surface,
                ),
              );
            },
      ),
    );
  }
}
