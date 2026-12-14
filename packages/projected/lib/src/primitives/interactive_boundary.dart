import 'package:flutter/widgets.dart';

import '../contracts/projected_state_interface.dart';
import '../contracts/projected_intent_interface.dart';
import '../intents/standard_intents.dart';

typedef IntentDispatcher<TIntent extends ProjectedIntentInterface> =
    void Function(TIntent intent);

class InteractiveBoundary<
  TState extends ProjectedStateInterface,
  TIntent extends ProjectedIntentInterface
>
    extends StatelessWidget {
  final TState? explicitState;
  final IntentDispatcher<TIntent>? onIntent;
  final WidgetStatesController? statesController;
  final TState Function(Set<WidgetState> states) stateResolver;
  final MouseCursor? cursor;

  /// Minimum hit-test area around the built child. The child keeps its own
  /// size and is centered; taps anywhere inside the larger area activate it.
  /// Defaults to [Size.zero], which adds no padding.
  final Size minTapTargetSize;
  final Widget Function(
    BuildContext context,
    TState state,
    IntentDispatcher<TIntent>? dispatch,
  )
  builder;

  const InteractiveBoundary({
    super.key,
    this.explicitState,
    this.onIntent,
    this.statesController,
    this.cursor,
    this.minTapTargetSize = Size.zero,
    required this.stateResolver,
    required this.builder,
  });

  void _handleTap(TState activeState) {
    if (!activeState.isInteractive) return;
    if (TapIntent() is TIntent) {
      onIntent?.call(TapIntent() as TIntent);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (explicitState != null) {
      return builder(context, explicitState!, onIntent);
    }

    return WidgetStatesControllerListener(
      statesController: statesController,
      builder: (context, controller) {
        final state = stateResolver(controller.value);
        final effectiveCursor =
            cursor ??
            (state.isInteractive
                ? SystemMouseCursors.click
                : SystemMouseCursors.basic);

        return FocusableActionDetector(
          enabled: state.isInteractive,
          mouseCursor: effectiveCursor,
          actions: state.isInteractive
              ? <Type, Action<Intent>>{
                  ActivateIntent: CallbackAction<ActivateIntent>(
                    onInvoke: (_) {
                      _handleTap(state);
                      return null;
                    },
                  ),
                }
              : const <Type, Action<Intent>>{},
          onShowFocusHighlight: (v) {
            controller.update(WidgetState.focused, v);
          },
          onShowHoverHighlight: (v) {
            controller.update(WidgetState.hovered, v);
          },
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: state.isInteractive
                ? (_) {
                    controller.update(WidgetState.pressed, true);
                  }
                : null,
            onTapUp: state.isInteractive
                ? (_) {
                    controller.update(WidgetState.pressed, false);
                  }
                : null,
            onTapCancel: state.isInteractive
                ? () {
                    controller.update(WidgetState.pressed, false);
                  }
                : null,
            onTap: state.isInteractive ? () => _handleTap(state) : null,
            child: minTapTargetSize == Size.zero
                ? builder(context, state, onIntent)
                : _MinTapTarget(
                    minSize: minTapTargetSize,
                    child: builder(context, state, onIntent),
                  ),
          ),
        );
      },
    );
  }
}

/// Grows its size to at least [minSize] while passing the incoming
/// constraints to [child] unchanged, so a stretched child stays stretched and
/// a small child keeps its size, centered inside the larger hit area.
class _MinTapTarget extends StatelessWidget {
  final Size minSize;
  final Widget child;

  const _MinTapTarget({required this.minSize, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      fit: StackFit.passthrough,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: minSize.width,
            minHeight: minSize.height,
          ),
        ),
        child,
      ],
    );
  }
}

class WidgetStatesControllerListener extends StatefulWidget {
  final WidgetStatesController? statesController;
  final Widget Function(BuildContext context, WidgetStatesController controller)
  builder;

  const WidgetStatesControllerListener({
    super.key,
    this.statesController,
    required this.builder,
  });

  @override
  State<WidgetStatesControllerListener> createState() =>
      _WidgetStatesControllerListenerState();
}

class _WidgetStatesControllerListenerState
    extends State<WidgetStatesControllerListener> {
  late WidgetStatesController _internalController;

  WidgetStatesController get _controller =>
      widget.statesController ?? _internalController;

  @override
  void initState() {
    super.initState();
    if (widget.statesController == null) {
      _internalController = WidgetStatesController();
    }
    _controller.addListener(_handleStateChange);
  }

  @override
  void didUpdateWidget(WidgetStatesControllerListener oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.statesController != oldWidget.statesController) {
      (oldWidget.statesController ?? _internalController).removeListener(
        _handleStateChange,
      );
      if (widget.statesController != null &&
          oldWidget.statesController == null) {
        _internalController.dispose();
      } else if (widget.statesController == null &&
          oldWidget.statesController != null) {
        _internalController = WidgetStatesController();
      }
      _controller.addListener(_handleStateChange);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_handleStateChange);
    if (widget.statesController == null) {
      _internalController.dispose();
    }
    super.dispose();
  }

  void _handleStateChange() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, _controller);
  }
}
