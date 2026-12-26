import 'package:flutter/widgets.dart';

import '../pack/projected_slot.dart';
import '../pack/projected_theme_pack.dart';
import '../pack/projected_theme_pack_scope.dart';
import '../platform/projected_platform_scope.dart';
import '../primitives/projected_surface.dart';
import '../projections/surface_projection.dart';
import '../state/standard_interaction_phase.dart';

/// Pack-agnostic surface container and card panel resolved from [ProjectedThemePackScope].
class ProjectedPanel extends StatelessWidget {
  final Widget child;
  final Widget? title;
  final Widget? trailing;
  final InteractionPhase explicitState;
  final String? semanticLabel;
  final ProjectedSlot<InteractionPhase>? slot;
  final ProjectedThemePack? pack;
  final bool _isCard;

  const ProjectedPanel({
    super.key,
    required this.child,
    this.title,
    this.trailing,
    this.explicitState = InteractionPhase.idle,
    this.semanticLabel,
    this.slot,
    this.pack,
  }) : _isCard = false;

  const ProjectedPanel.card({
    super.key,
    required this.child,
    this.title,
    this.trailing,
    this.explicitState = InteractionPhase.idle,
    this.semanticLabel,
    this.slot,
    this.pack,
  }) : _isCard = true;

  ProjectedSlot<InteractionPhase> _resolveEffectiveSlot(
    ProjectedThemePack activePack,
  ) {
    if (slot != null) return slot!;
    if (_isCard) {
      return activePack.hasSlot(ProjectedSlots.card)
          ? ProjectedSlots.card
          : ProjectedSlots.panel;
    }
    if (activePack.hasSlot(ProjectedSlots.panel)) {
      return ProjectedSlots.panel;
    }
    return ProjectedSlots.surface;
  }

  @override
  Widget build(BuildContext context) {
    final ProjectedThemePack activePack =
        pack ?? ProjectedThemePackScope.of(context);
    final ProjectedSlot<InteractionPhase> effectiveSlot = _resolveEffectiveSlot(
      activePack,
    );
    final SurfaceProjection projection = activePack.project<InteractionPhase>(
      effectiveSlot,
      explicitState,
      platformTarget: ProjectedPlatformScope.maybeOf(context),
    );

    final Widget? customFrame = activePack.buildPart<ProjectedPanelFrameData>(
      ProjectedParts.panelFrame,
      context,
      ProjectedPanelFrameData(
        title: title,
        trailing: trailing,
        child: child,
        projection: projection,
        isCard: _isCard,
      ),
    );

    final Widget body =
        customFrame ??
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (title != null || trailing != null) ...<Widget>[
              Row(
                children: <Widget>[
                  if (title != null)
                    Expanded(
                      child: DefaultTextStyle(
                        style:
                            projection.textStyle ??
                            TextStyle(
                              color: projection.contentColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                        child: title!,
                      ),
                    )
                  else
                    const Spacer(),
                  ?trailing,
                ],
              ),
              const SizedBox(height: 10),
            ],
            child,
          ],
        );

    final Widget surface = ProjectedSurface.flat(
      projection: projection,
      child: body,
    );

    final Widget chromed = activePack.wrapSurfaceChrome(
      context,
      slot: effectiveSlot,
      projection: projection,
      state: explicitState,
      child: surface,
    );

    if (semanticLabel == null) {
      return chromed;
    }
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: semanticLabel,
      child: chromed,
    );
  }
}
