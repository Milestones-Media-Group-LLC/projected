import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../tokens/chronos_tokens.dart';
import '../projectors/chronos_slider_projectors.dart';

class ChronosSlider extends StatefulWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final ChronosTokens tokens;

  const ChronosSlider({
    super.key,
    required this.value,
    required this.tokens,
    this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
  }) : assert(min < max),
       assert(value >= min && value <= max);

  @override
  State<ChronosSlider> createState() => _ChronosSliderState();
}

class _ChronosSliderState extends State<ChronosSlider> {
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
          final activeProjection = projectChronosSliderActiveTrack(
            widget.tokens,
            state,
          );
          final inactiveProjection = projectChronosSliderInactiveTrack(
            widget.tokens,
            state,
          );
          final thumbProjection = projectChronosSliderThumb(
            widget.tokens,
            state,
          );

          final fraction =
              (widget.value - widget.min) / (widget.max - widget.min);

          void updateFromLocalPosition(Offset localPosition) {
            if (widget.onChanged == null) return;
            final RenderBox box = context.findRenderObject() as RenderBox;
            final dx = localPosition.dx;
            final double width = box.size.width - 24.0; // padding
            if (width <= 0) return;

            final double normalized = (dx - 12.0).clamp(0.0, width) / width;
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
              height: 32, // LCARS style touch target height
              width: double.infinity,
              child: CustomPaint(
                painter: ProjectedSliderPainter(
                  fraction: fraction,
                  inactiveTrack: inactiveProjection,
                  activeTrack: activeProjection,
                  thumb: thumbProjection,
                  horizontalPadding: 12.0,
                  trackHeight: 8.0,
                  thumbSize: const Size(16, 24),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
