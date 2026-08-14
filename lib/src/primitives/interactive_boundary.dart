import 'package:flutter/widgets.dart';
import '../state/interaction_phase.dart';

class InteractiveBoundary extends StatefulWidget {
  final Widget Function(BuildContext context, InteractionPhase phase) builder;
  final VoidCallback? onPressed;
  final bool disabled;

  const InteractiveBoundary({
    super.key,
    required this.builder,
    this.onPressed,
    this.disabled = false,
  });

  @override
  State<InteractiveBoundary> createState() => _InteractiveBoundaryState();
}

class _InteractiveBoundaryState extends State<InteractiveBoundary> {
  bool _isHovered = false;
  bool _isFocused = false;
  bool _isPressed = false;

  InteractionPhase get _currentPhase {
    if (widget.disabled) return InteractionPhase.disabled;
    if (_isPressed) return InteractionPhase.pressed;
    if (_isFocused) return InteractionPhase.focused;
    if (_isHovered) return InteractionPhase.hovered;
    return InteractionPhase.idle;
  }

  @override
  Widget build(BuildContext context) {
    return FocusableActionDetector(
      enabled: !widget.disabled,
      onShowFocusHighlight: (v) => setState(() => _isFocused = v),
      onShowHoverHighlight: (v) => setState(() => _isHovered = v),
      actions: <Type, Action<Intent>>{
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (intent) {
            if (!widget.disabled) {
              widget.onPressed?.call();
            }
            return null;
          },
        ),
      },
      child: GestureDetector(
        onTapDown: widget.disabled ? null : (_) => setState(() => _isPressed = true),
        onTapUp: widget.disabled ? null : (_) => setState(() => _isPressed = false),
        onTapCancel: widget.disabled ? null : () => setState(() => _isPressed = false),
        onTap: widget.disabled ? null : widget.onPressed,
        behavior: HitTestBehavior.opaque,
        child: widget.builder(context, _currentPhase),
      ),
    );
  }
}
