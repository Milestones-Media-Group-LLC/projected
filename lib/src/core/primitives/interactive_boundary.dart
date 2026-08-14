import 'package:flutter/widgets.dart';
import '../contracts/projected_state_interface.dart';
import '../contracts/projected_intent_interface.dart';
import '../state/standard_interaction_phase.dart';
import '../intents/standard_intents.dart';

typedef IntentDispatcher<TIntent extends ProjectedIntentInterface> = void
    Function(TIntent intent);

class InteractiveBoundary<TState extends ProjectedStateInterface,
    TIntent extends ProjectedIntentInterface> extends StatefulWidget {
  final TState? explicitState;
  final IntentDispatcher<TIntent>? onIntent;
  final Widget Function(BuildContext context, TState state,
      IntentDispatcher<TIntent>? dispatch) builder;

  const InteractiveBoundary({
    super.key,
    this.explicitState,
    this.onIntent,
    required this.builder,
  });

  @override
  State<InteractiveBoundary<TState, TIntent>> createState() =>
      _InteractiveBoundaryState<TState, TIntent>();
}

class _InteractiveBoundaryState<TState extends ProjectedStateInterface,
        TIntent extends ProjectedIntentInterface>
    extends State<InteractiveBoundary<TState, TIntent>> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  InteractionPhase get _derivedPhase {
    if (widget.onIntent == null) return InteractionPhase.disabled;
    if (_pressed) return InteractionPhase.pressed;
    if (_hovered) return InteractionPhase.hovered;
    if (_focused) return InteractionPhase.focused;
    return InteractionPhase.idle;
  }

  TState get _activeState {
    if (widget.explicitState != null) return widget.explicitState!;
    return _derivedPhase as TState;
  }

  void _handleTap() {
    if (!_activeState.isInteractive) return;
    if (TapIntent() is TIntent) {
      widget.onIntent?.call(TapIntent() as TIntent);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = _activeState;

    return FocusableActionDetector(
      enabled: state.isInteractive,
      onShowFocusHighlight: (v) => setState(() => _focused = v),
      onShowHoverHighlight: (v) => setState(() => _hovered = v),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown:
            state.isInteractive ? (_) => setState(() => _pressed = true) : null,
        onTapUp: state.isInteractive
            ? (_) => setState(() => _pressed = false)
            : null,
        onTapCancel:
            state.isInteractive ? () => setState(() => _pressed = false) : null,
        onTap: _handleTap,
        child: widget.builder(context, state, widget.onIntent),
      ),
    );
  }
}
