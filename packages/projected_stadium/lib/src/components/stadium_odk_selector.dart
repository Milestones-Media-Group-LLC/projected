import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../pack/stadium_pack_lookup.dart';
import '../pack/stadium_slots.dart';

/// Mutually-exclusive 4-way ODKR (`OFF` / `DEF` / `ST-K` / `ST-R`) phase
/// selector designed for RIVET sideline tagging and DNA OS film classification.
class StadiumOdkSelector extends StatelessWidget {
  final StadiumOdkPhase selected;
  final ValueChanged<StadiumOdkPhase>? onChanged;
  final bool compact;
  final String? semanticLabel;
  final ProjectedThemePack? pack;

  const StadiumOdkSelector({
    super.key,
    required this.selected,
    this.onChanged,
    this.compact = false,
    this.semanticLabel,
    this.pack,
  });

  SurfaceProjection _applyInteractionPhase(
    SurfaceProjection base,
    InteractionPhase interaction,
  ) {
    if (interaction == InteractionPhase.idle) {
      return base;
    }

    Decoration decoration = base.decoration;
    Color? contentColor = base.contentColor;
    double scale = base.scale;

    if (interaction == InteractionPhase.disabled) {
      contentColor = contentColor?.withAlpha(115);
      if (decoration is BoxDecoration) {
        decoration = decoration.copyWith(
          color: decoration.color?.withAlpha(115),
          border: decoration.border is Border
              ? Border.all(
                  color: (decoration.border! as Border).top.color.withAlpha(
                    115,
                  ),
                  width: (decoration.border! as Border).top.width,
                )
              : decoration.border,
        );
      }
      return base.copyWith(
        decoration: decoration,
        contentColor: contentColor,
        textStyle: base.textStyle?.copyWith(color: contentColor),
      );
    }

    if (interaction == InteractionPhase.pressed) {
      scale = 0.96;
    } else if (interaction == InteractionPhase.hovered ||
        interaction == InteractionPhase.focused) {
      if (decoration is BoxDecoration) {
        final BorderSide? topSide = decoration.border is Border
            ? (decoration.border! as Border).top
            : null;
        decoration = decoration.copyWith(
          color: decoration.color != null && contentColor != null
              ? Color.lerp(decoration.color, contentColor, 0.12)
              : decoration.color,
          border: topSide != null
              ? Border.all(
                  color:
                      interaction == InteractionPhase.focused &&
                          contentColor != null
                      ? contentColor
                      : topSide.color,
                  width: interaction == InteractionPhase.focused
                      ? topSide.width + 0.5
                      : topSide.width,
                )
              : decoration.border,
        );
      }
    }

    return base.copyWith(decoration: decoration, scale: scale);
  }

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = onChanged != null;
    final PlatformTarget? scopedPlatform = ProjectedPlatformScope.maybeOf(
      context,
    );
    final PlatformTarget effectivePlatform =
        scopedPlatform ?? PlatformTarget.fromContext(context);
    final bool isTouch = effectivePlatform.input == InputModality.touch;

    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: semanticLabel ?? 'ODKR phase selector',
      child: Wrap(
        spacing: 6.0,
        runSpacing: 6.0,
        children: StadiumOdkPhase.values.map((StadiumOdkPhase phase) {
          final bool isSelected = phase == selected;
          final ProjectedSlot<StadiumOdkPhase> slot = isSelected
              ? StadiumSlots.odkActive
              : StadiumSlots.odkInactive;
          final ProjectedThemePack activePack = resolveStadiumPackForSlot(
            context,
            pack: pack,
            requiredSlot: slot,
          );
          final StadiumPackExtension ext = resolveStadiumExtension(
            context,
            pack: activePack,
          );
          final double minWidth = isTouch ? ext.minTouchTarget : 44.0;
          final double minHeight = isTouch
              ? ext.minTouchTarget
              : ext.compactRowHeight;
          final SurfaceProjection baseProjection = activePack
              .project<StadiumOdkPhase>(
                slot,
                phase,
                platformTarget: scopedPlatform,
              );

          return Semantics(
            container: true,
            button: true,
            inMutuallyExclusiveGroup: true,
            selected: isSelected,
            enabled: isEnabled,
            label: '${phase.fullName} (${phase.code})',
            child: InteractiveBoundary<InteractionPhase, StandardIntent>(
              stateResolver: (Set<WidgetState> states) =>
                  InteractionPhase.resolve(states, disabled: !isEnabled),
              onIntent: (StandardIntent intent) {
                if (intent is TapIntent) {
                  onChanged?.call(phase);
                }
              },
              builder:
                  (
                    BuildContext context,
                    InteractionPhase interaction,
                    IntentDispatcher<StandardIntent>? dispatch,
                  ) {
                    final SurfaceProjection effectiveProjection =
                        _applyInteractionPhase(baseProjection, interaction);

                    final Widget pill = ConstrainedBox(
                      constraints: BoxConstraints(
                        minWidth: minWidth,
                        minHeight: minHeight,
                      ),
                      child: ProjectedSurface(
                        projection: effectiveProjection,
                        child: Center(
                          widthFactor: 1.0,
                          heightFactor: 1.0,
                          child: ExcludeSemantics(
                            child: Text(
                              compact ? phase.shortLabel : phase.code,
                            ),
                          ),
                        ),
                      ),
                    );

                    return activePack.wrapSurfaceChrome(
                      context,
                      slot: slot,
                      projection: effectiveProjection,
                      state: phase,
                      child: pill,
                    );
                  },
            ),
          );
        }).toList(),
      ),
    );
  }
}
