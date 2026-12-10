import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../tokens/m3_color_scheme.dart';
import '../projectors/m3_slider_projectors.dart';
import '../cache/m3_projection_matrix.dart';
import '../adapters/m3_adapter.dart';
import 'package:flutter/material.dart' show Theme;

class M3Slider extends StatefulWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;

  const M3Slider({
    super.key,
    required this.value,
    this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
  }) : assert(min < max),
       assert(value >= min && value <= max);

  @override
  State<M3Slider> createState() => _M3SliderState();
}

class _M3SliderState extends State<M3Slider> {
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
    final tokens = Theme.of(context).colorScheme.toM3Tokens();

    final activeMatrix = M3ProjectionMatrix.compute(
      tokens,
      projectM3SliderActiveTrack,
    );
    final inactiveMatrix = M3ProjectionMatrix.compute(
      tokens,
      projectM3SliderInactiveTrack,
    );
    final thumbMatrix = M3ProjectionMatrix.compute(
      tokens,
      projectM3SliderThumb,
    );

    SurfaceProjection cachedActive(M3ColorScheme t, InteractionPhase s) =>
        activeMatrix.project(t, s);
    SurfaceProjection cachedInactive(M3ColorScheme t, InteractionPhase s) =>
        inactiveMatrix.project(t, s);
    SurfaceProjection cachedThumb(M3ColorScheme t, InteractionPhase s) =>
        thumbMatrix.project(t, s);

    final onChanged = widget.onChanged;
    final range = widget.max - widget.min;
    final step = range / 10;
    String percent(double v) => '${((v - widget.min) / range * 100).round()}%';
    final increased = (widget.value + step).clamp(widget.min, widget.max);
    final decreased = (widget.value - step).clamp(widget.min, widget.max);

    return Semantics(
      slider: true,
      enabled: onChanged != null,
      value: percent(widget.value),
      increasedValue: percent(increased),
      decreasedValue: percent(decreased),
      onIncrease: onChanged == null ? null : () => onChanged(increased),
      onDecrease: onChanged == null ? null : () => onChanged(decreased),
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        statesController: _statesController,
        stateResolver: (states) => InteractionPhase.resolve(
          states,
          disabled: widget.onChanged == null,
        ),
        builder: (context, state, dispatch) {
          final activeProjection = cachedActive(tokens, state);
          final inactiveProjection = cachedInactive(tokens, state);
          final thumbProjection = cachedThumb(tokens, state);

          final fraction =
              (widget.value - widget.min) / (widget.max - widget.min);

          void updateFromLocalPosition(Offset localPosition) {
            if (widget.onChanged == null) return;
            final RenderBox box = context.findRenderObject() as RenderBox;
            final dx = localPosition.dx;
            final double width = box.size.width - 40.0; // padding
            if (width <= 0) return;

            final double normalized = (dx - 20.0).clamp(0.0, width) / width;
            final newValue =
                widget.min + (widget.max - widget.min) * normalized;
            widget.onChanged!(newValue);
          }

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: widget.onChanged == null
                ? null
                : (details) {
                    _setPressed(true);
                    updateFromLocalPosition(details.localPosition);
                  },
            onTapUp: widget.onChanged == null
                ? null
                : (_) => _setPressed(false),
            onTapCancel: widget.onChanged == null
                ? null
                : () => _setPressed(false),
            onHorizontalDragStart: widget.onChanged == null
                ? null
                : (details) {
                    _setPressed(true);
                    updateFromLocalPosition(details.localPosition);
                  },
            onHorizontalDragUpdate: widget.onChanged == null
                ? null
                : (details) => updateFromLocalPosition(details.localPosition),
            onHorizontalDragEnd: widget.onChanged == null
                ? null
                : (_) => _setPressed(false),
            onHorizontalDragCancel: widget.onChanged == null
                ? null
                : () => _setPressed(false),
            child: SizedBox(
              height: 48, // Touch target height
              width: double.infinity,
              child: CustomPaint(
                painter: ProjectedSliderPainter(
                  fraction: fraction,
                  inactiveTrack: inactiveProjection,
                  activeTrack: activeProjection,
                  thumb: thumbProjection,
                  horizontalPadding: 20.0,
                  trackHeight: 4.0,
                  thumbSize: const Size(20, 20),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
