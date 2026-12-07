import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../pack/stadium_pack_lookup.dart';
import '../pack/stadium_slots.dart';

/// Quick-action play/event tagging button with optional keyboard shortcut
/// badge and touch-target sizing for sideline ergonomics.
class StadiumPlayTagButton extends StatelessWidget {
  final String label;
  final String? shortcutHint;
  final bool selected;
  final VoidCallback? onPressed;
  final Widget? icon;
  final String? semanticLabel;
  final ProjectedThemePack? pack;

  const StadiumPlayTagButton({
    super.key,
    required this.label,
    this.shortcutHint,
    this.selected = false,
    this.onPressed,
    this.icon,
    this.semanticLabel,
    this.pack,
  });

  @override
  Widget build(BuildContext context) {
    final ProjectedSlot<InteractionPhase> slot = selected
        ? StadiumSlots.playTagSelected
        : StadiumSlots.playTag;
    final ProjectedThemePack activePack = resolveStadiumPackForSlot(
      context,
      pack: pack,
      requiredSlot: slot,
    );
    final PlatformTarget? scopedPlatform = ProjectedPlatformScope.maybeOf(
      context,
    );
    final PlatformTarget effectivePlatform =
        scopedPlatform ?? PlatformTarget.fromContext(context);
    final bool isTouch = effectivePlatform.input == InputModality.touch;
    final StadiumPackExtension ext = resolveStadiumExtension(
      context,
      pack: activePack,
    );
    final double minTouchTarget = ext.minTouchTarget;
    final ProjectedSlotResolver<InteractionPhase> resolver = activePack
        .resolve<InteractionPhase>(slot, platformTarget: scopedPlatform);

    final String effectiveSemantics =
        semanticLabel ??
        (shortcutHint != null ? '$label ($shortcutHint)' : label);

    return Semantics(
      container: true,
      button: true,
      selected: selected,
      enabled: onPressed != null,
      label: effectiveSemantics,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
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
              final Color fg =
                  projection.contentColor ?? const Color(0xFFF8FAFC);

              final Widget content = ExcludeSemantics(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    if (icon != null) ...<Widget>[
                      IconTheme(
                        data: IconThemeData(color: fg, size: 16.0),
                        child: icon!,
                      ),
                      const SizedBox(width: 6.0),
                    ],
                    Text(label),
                    if (shortcutHint != null) ...<Widget>[
                      const SizedBox(width: 8.0),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: fg.withAlpha(24),
                          borderRadius: BorderRadius.circular(3.0),
                          border: Border.all(color: fg.withAlpha(90)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5.0,
                            vertical: 1.0,
                          ),
                          child: Text(
                            shortcutHint!,
                            style: TextStyle(
                              color: fg,
                              fontSize: 10.0,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              );

              final Widget surface = ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: isTouch ? minTouchTarget : 44.0,
                  minHeight: isTouch ? minTouchTarget : ext.compactRowHeight,
                ),
                child: ProjectedSurface(
                  projection: projection,
                  child: Center(
                    widthFactor: 1.0,
                    heightFactor: 1.0,
                    child: content,
                  ),
                ),
              );

              return activePack.wrapSurfaceChrome(
                context,
                slot: slot,
                projection: projection,
                state: state,
                child: surface,
              );
            },
      ),
    );
  }
}
