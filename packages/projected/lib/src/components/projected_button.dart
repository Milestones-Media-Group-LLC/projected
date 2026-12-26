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

/// Pack-agnostic interactive button resolved from [ProjectedThemePackScope].
class ProjectedButton extends StatelessWidget {
  final Widget child;
  final Widget? icon;
  final VoidCallback? onPressed;
  final bool selected;
  final Size? minSize;
  final InteractionPhase? explicitState;
  final String? semanticLabel;
  final ProjectedSlot<InteractionPhase>? slot;
  final ProjectedThemePack? pack;
  final ProjectedSlot<InteractionPhase>? _variantSlot;

  const ProjectedButton({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    this.selected = false,
    this.minSize,
    this.explicitState,
    this.semanticLabel,
    this.slot,
    this.pack,
  }) : _variantSlot = null;

  const ProjectedButton.secondary({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    this.selected = false,
    this.minSize,
    this.explicitState,
    this.semanticLabel,
    this.slot,
    this.pack,
  }) : _variantSlot = ProjectedSlots.buttonSecondary;

  const ProjectedButton.outlined({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    this.selected = false,
    this.minSize,
    this.explicitState,
    this.semanticLabel,
    this.slot,
    this.pack,
  }) : _variantSlot = ProjectedSlots.buttonOutlined;

  const ProjectedButton.ghost({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    this.selected = false,
    this.minSize,
    this.explicitState,
    this.semanticLabel,
    this.slot,
    this.pack,
  }) : _variantSlot = ProjectedSlots.buttonGhost;

  const ProjectedButton.danger({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    this.selected = false,
    this.minSize,
    this.explicitState,
    this.semanticLabel,
    this.slot,
    this.pack,
  }) : _variantSlot = ProjectedSlots.buttonDanger;

  ProjectedSlot<InteractionPhase> _resolveEffectiveSlot(
    ProjectedThemePack activePack,
  ) {
    if (slot != null) return slot!;
    if (_variantSlot != null) {
      if (activePack.hasSlot(_variantSlot)) {
        return _variantSlot;
      }
      return ProjectedSlots.buttonPrimary;
    }
    if (selected && activePack.hasSlot(ProjectedSlots.buttonSelected)) {
      return ProjectedSlots.buttonSelected;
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

              final Widget labelRow = ExcludeSemantics(
                excluding: semanticLabel != null,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    if (icon != null) ...<Widget>[
                      IconTheme(
                        data: IconThemeData(
                          color: projection.contentColor,
                          size: 18,
                        ),
                        child: icon!,
                      ),
                      const SizedBox(width: 8),
                    ],
                    DefaultTextStyle(
                      style: projection.textStyle ?? const TextStyle(),
                      child: child,
                    ),
                  ],
                ),
              );

              final Widget surface = ProjectedSurface(
                projection: projection,
                child: minSize == null
                    ? labelRow
                    : Center(
                        widthFactor: 1.0,
                        heightFactor: 1.0,
                        child: labelRow,
                      ),
              );

              final Widget chromed = activePack.wrapSurfaceChrome(
                context,
                slot: effectiveSlot,
                projection: projection,
                state: state,
                child: surface,
              );

              if (minSize == null) {
                return chromed;
              }
              return ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: minSize!.width,
                  minHeight: minSize!.height,
                ),
                child: chromed,
              );
            },
      ),
    );
  }
}
