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

/// Pack-agnostic checkbox resolved from [ProjectedThemePackScope].
class ProjectedCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;
  final ProjectedThemePack? pack;

  const ProjectedCheckbox({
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
    final ProjectedSlot<InteractionPhase> slot = value
        ? ProjectedSlots.checkboxSelected
        : ProjectedSlots.checkboxUnselected;
    final ProjectedSlotResolver<InteractionPhase> resolver = activePack
        .resolve<InteractionPhase>(
          slot,
          platformTarget: ProjectedPlatformScope.maybeOf(context),
        );

    return Semantics(
      container: true,
      checked: value,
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
              final SurfaceProjection projection = resolver.project(state);
              final Widget? customIndicator = activePack
                  .buildPart<ProjectedCheckboxIndicatorData>(
                    ProjectedParts.checkboxIndicator,
                    context,
                    ProjectedCheckboxIndicatorData(
                      selected: value,
                      phase: state,
                      projection: projection,
                    ),
                  );

              final Widget indicator =
                  customIndicator ??
                  (value
                      ? CustomPaint(
                          painter: _DefaultCheckPainter(
                            color:
                                projection.contentColor ??
                                const Color(0xFFFFFFFF),
                          ),
                        )
                      : const SizedBox.shrink());

              return activePack.wrapSurfaceChrome(
                context,
                slot: slot,
                projection: projection,
                state: state,
                child: ProjectedSurface(
                  projection: projection,
                  child: SizedBox(width: 20, height: 20, child: indicator),
                ),
              );
            },
      ),
    );
  }
}

class _DefaultCheckPainter extends CustomPainter {
  final Color color;

  const _DefaultCheckPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final Path path = Path()
      ..moveTo(size.width * 0.22, size.height * 0.52)
      ..lineTo(size.width * 0.44, size.height * 0.74)
      ..lineTo(size.width * 0.78, size.height * 0.30);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _DefaultCheckPainter oldDelegate) {
    return color != oldDelegate.color;
  }
}
