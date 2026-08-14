import '../contracts/projected_state_interface.dart';

/// Standard 5-phase interaction state implementing ProjectedStateInterface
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
}
