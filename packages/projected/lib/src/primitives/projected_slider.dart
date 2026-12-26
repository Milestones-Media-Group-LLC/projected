import 'package:flutter/widgets.dart';

import '../intents/standard_intents.dart';
import '../pack/projected_slot.dart';
import '../pack/projected_theme_pack.dart';
import '../pack/projected_theme_pack_scope.dart';
import '../platform/platform_target.dart';
import '../platform/projected_platform_scope.dart';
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
///
/// When [activeTrack], [inactiveTrack], or [thumb] is omitted, resolves the
/// corresponding [ProjectedSlots] entry from [pack] or the ambient
/// [ProjectedThemePackScope].
class ProjectedSlider extends StatefulWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final double height;
  final double horizontalPadding;
  final double trackHeight;
  final Size thumbSize;
  final ProjectedSliderPartResolver? activeTrack;
  final ProjectedSliderPartResolver? inactiveTrack;
  final ProjectedSliderPartResolver? thumb;
  final String? semanticLabel;
  final ProjectedThemePack? pack;

  const ProjectedSlider({
    super.key,
    required this.value,
    this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
    this.height = 44.0,
    this.horizontalPadding = 12.0,
    this.trackHeight = 6.0,
    this.thumbSize = const Size.square(20.0),
    this.activeTrack,
    this.inactiveTrack,
    this.thumb,
    this.semanticLabel,
    this.pack,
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

  void _setPressed(bool pressed) =>
      _statesController.update(WidgetState.pressed, pressed);

  void _updateFromLocalPosition(BuildContext context, Offset localPosition) {
    final ValueChanged<double>? onChanged = widget.onChanged;
    if (onChanged == null) return;
    final RenderBox box = context.findRenderObject()! as RenderBox;
    final double width = box.size.width - (widget.horizontalPadding * 2);
    if (width <= 0) return;
    final double range = widget.max - widget.min;
    final double normalized =
        (localPosition.dx - widget.horizontalPadding).clamp(0.0, width) / width;
    onChanged(widget.min + range * normalized);
  }

  (
    ProjectedSliderPartResolver,
    ProjectedSliderPartResolver,
    ProjectedSliderPartResolver,
  )
  _resolveParts(BuildContext context) {
    if (widget.activeTrack != null &&
        widget.inactiveTrack != null &&
        widget.thumb != null) {
      return (widget.activeTrack!, widget.inactiveTrack!, widget.thumb!);
    }
    final ProjectedThemePack activePack =
        widget.pack ?? ProjectedThemePackScope.of(context);
    final PlatformTarget? platform = ProjectedPlatformScope.maybeOf(context);
    return (
      widget.activeTrack ??
          activePack
              .resolve<InteractionPhase>(
                ProjectedSlots.sliderActiveTrack,
                platformTarget: platform,
              )
              .project,
      widget.inactiveTrack ??
          activePack
              .resolve<InteractionPhase>(
                ProjectedSlots.sliderInactiveTrack,
                platformTarget: platform,
              )
              .project,
      widget.thumb ??
          activePack
              .resolve<InteractionPhase>(
                ProjectedSlots.sliderThumb,
                platformTarget: platform,
              )
              .project,
    );
  }

  Widget _buildTrackSurface(
    BuildContext context,
    InteractionPhase state,
    ProjectedSliderPartResolver activeTrack,
    ProjectedSliderPartResolver inactiveTrack,
    ProjectedSliderPartResolver thumb,
  ) {
    final ValueChanged<double>? onChanged = widget.onChanged;
    final double fraction =
        (widget.value - widget.min) / (widget.max - widget.min);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: onChanged == null
          ? null
          : (TapDownDetails details) {
              _setPressed(true);
              _updateFromLocalPosition(context, details.localPosition);
            },
      onTapUp: onChanged == null ? null : (_) => _setPressed(false),
      onTapCancel: onChanged == null ? null : () => _setPressed(false),
      onHorizontalDragStart: onChanged == null
          ? null
          : (DragStartDetails details) {
              _setPressed(true);
              _updateFromLocalPosition(context, details.localPosition);
            },
      onHorizontalDragUpdate: onChanged == null
          ? null
          : (DragUpdateDetails details) =>
                _updateFromLocalPosition(context, details.localPosition),
      onHorizontalDragEnd: onChanged == null ? null : (_) => _setPressed(false),
      onHorizontalDragCancel: onChanged == null
          ? null
          : () => _setPressed(false),
      child: SizedBox(
        height: widget.height,
        width: double.infinity,
        child: CustomPaint(
          painter: ProjectedSliderPainter(
            fraction: fraction,
            inactiveTrack: inactiveTrack(state),
            activeTrack: activeTrack(state),
            thumb: thumb(state),
            horizontalPadding: widget.horizontalPadding,
            trackHeight: widget.trackHeight,
            thumbSize: widget.thumbSize,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ValueChanged<double>? onChanged = widget.onChanged;
    final double range = widget.max - widget.min;
    final double step = range / 10;
    String percent(double v) => '${((v - widget.min) / range * 100).round()}%';
    final double increased = (widget.value + step).clamp(
      widget.min,
      widget.max,
    );
    final double decreased = (widget.value - step).clamp(
      widget.min,
      widget.max,
    );
    final (activeTrack, inactiveTrack, thumb) = _resolveParts(context);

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
        stateResolver: (Set<WidgetState> states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        builder: (BuildContext context, InteractionPhase state, _) =>
            _buildTrackSurface(
              context,
              state,
              activeTrack,
              inactiveTrack,
              thumb,
            ),
      ),
    );
  }
}
