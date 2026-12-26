import '../contracts/projected_state_interface.dart';

/// Standard 5-phase interaction state implementing ProjectedStateInterface
import 'package:flutter/widgets.dart';

/// Standard pointer and keyboard interaction phases supported by default projectors.
enum InteractionPhase implements ProjectedStateInterface {
  idle,
  hovered,
  focused,
  pressed,
  disabled;

  @override
  bool get isInteractive => this != InteractionPhase.disabled;

  @override
  String get stateName => name;

  static InteractionPhase resolve(
    Set<WidgetState> states, {
    bool disabled = false,
  }) {
    if (disabled) return InteractionPhase.disabled;
    if (states.contains(WidgetState.pressed)) return InteractionPhase.pressed;
    if (states.contains(WidgetState.hovered)) return InteractionPhase.hovered;
    if (states.contains(WidgetState.focused)) return InteractionPhase.focused;
    return InteractionPhase.idle;
  }
}
