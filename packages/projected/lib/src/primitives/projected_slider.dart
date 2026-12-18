import 'package:flutter/widgets.dart';

import '../intents/standard_intents.dart';
import '../projections/surface_projection.dart';
import '../state/standard_interaction_phase.dart';
import 'interactive_boundary.dart';
import 'projected_slider_painter.dart';

/// Resolves a [SurfaceProjection] for a slider part given the current
/// [InteractionPhase].
typedef ProjectedSliderPartResolver = SurfaceProjection Function(
  InteractionPhase state,
);

/// Headless slider primitive managing interaction states, semantics, pointer
/// normalization, and painting via [ProjectedSliderPainter].
class ProjectedSlider extends StatefulWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final double height;
  final double horizontalPadding;
  final double trackHeight;
  final Size thumbSize;
  final ProjectedSliderPartResolver activeTrack;
  final ProjectedSliderPartResolver inactiveTrack;
  final ProjectedSliderPartResolver thumb;
  final String? semanticLabel;

  const ProjectedSlider({
    super.key,
    required this.value,
    this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
    required this.height,
    required this.horizontalPadding,
    required this.trackHeight,
    required this.thumbSize,
    required this.activeTrack,
    required this.inactiveTrack,
    required this.thumb,
    this.semanticLabel,
  }) : assert(min < max),
       assert(value >= min && value <= max);

  @override
  State<ProjectedSlider> createState() => _ProjectedSliderState();
}

class _ProjectedSliderState extends State<ProjectedSlider> {
  final WidgetStatesController _statesController = WidgetStatesController();

  @override
  void dispose() {
    _statesController.dispose();
    super.dispose();
  }

  void _setPressed(bool pressed) {
    _statesController.update(WidgetState.pressed, pressed);
  }

  @override
  Widget build(BuildContext context) {
    final onChanged = widget.onChanged;
    final range = widget.max - widget.min;
    final step = range / 10;
    String percent(double v) => '${((v - widget.min) / range * 100).round()}%';
    final increased = (widget.value + step).clamp(widget.min, widget.max);
    final decreased = (widget.value - step).clamp(widget.min, widget.max);

    return Semantics(
      container: true,
      slider: true,
      enabled: onChanged != null,
      label: widget.semanticLabel,
      value: percent(widget.value),
      increasedValue: percent(increased),
      decreasedValue: percent(decreased),
      onIncrease: onChanged == null ? null : () => onChanged(increased),
      onDecrease: onChanged == null ? null : () => onChanged(decreased),
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        statesController: _statesController,
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        builder: (context, state, dispatch) {
          final activeProjection = widget.activeTrack(state);
          final inactiveProjection = widget.inactiveTrack(state);
          final thumbProjection = widget.thumb(state);

          final fraction = (widget.value - widget.min) / range;

          void updateFromLocalPosition(Offset localPosition) {
            if (onChanged == null) return;
            final RenderBox box = context.findRenderObject() as RenderBox;
            final dx = localPosition.dx;
            final double width =
                box.size.width - (widget.horizontalPadding * 2);
            if (width <= 0) return;

            final double normalized =
                (dx - widget.horizontalPadding).clamp(0.0, width) / width;
            final newValue = widget.min + range * normalized;
            onChanged(newValue);
          }

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: onChanged == null
                ? null
                : (details) {
                    _setPressed(true);
                    updateFromLocalPosition(details.localPosition);
                  },
            onTapUp: onChanged == null ? null : (_) => _setPressed(false),
            onTapCancel: onChanged == null ? null : () => _setPressed(false),
            onHorizontalDragStart: onChanged == null
                ? null
                : (details) {
                    _setPressed(true);
                    updateFromLocalPosition(details.localPosition);
                  },
            onHorizontalDragUpdate: onChanged == null
                ? null
                : (details) => updateFromLocalPosition(details.localPosition),
            onHorizontalDragEnd: onChanged == null
                ? null
                : (_) => _setPressed(false),
            onHorizontalDragCancel: onChanged == null
                ? null
                : () => _setPressed(false),
            child: SizedBox(
              height: widget.height,
              width: double.infinity,
              child: CustomPaint(
                painter: ProjectedSliderPainter(
                  fraction: fraction,
                  inactiveTrack: inactiveProjection,
                  activeTrack: activeProjection,
                  thumb: thumbProjection,
                  horizontalPadding: widget.horizontalPadding,
                  trackHeight: widget.trackHeight,
                  thumbSize: widget.thumbSize,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
