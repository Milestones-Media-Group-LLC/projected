import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../tokens/chronos_tokens.dart';
import '../projectors/chronos_text_field_projectors.dart';

class ChronosTextField extends StatefulWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? placeholder;
  final bool obscureText;
  final bool enabled;
  final ChronosTokens tokens;

  const ChronosTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.placeholder,
    this.obscureText = false,
    this.enabled = true,
    required this.tokens,
  });

  @override
  State<ChronosTextField> createState() => _ChronosTextFieldState();
}

class _ChronosTextFieldState extends State<ChronosTextField> {
  TextEditingController? _internalController;
  FocusNode? _internalFocusNode;
  final WidgetStatesController _statesController = WidgetStatesController();

  TextEditingController get _effectiveController => widget.controller ?? _internalController!;
  FocusNode get _effectiveFocusNode => widget.focusNode ?? _internalFocusNode!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TextEditingController();
    }
    if (widget.focusNode == null) {
      _internalFocusNode = FocusNode();
    }
    _effectiveController.addListener(_handleTextChange);
    _effectiveFocusNode.addListener(_handleFocusChange);
    if (!widget.enabled) {
      _statesController.update(WidgetState.disabled, true);
    }
  }

  void _handleTextChange() {
    setState(() {}); // Rebuild when text changes to hide/show placeholder
  }

  void _handleFocusChange() {
    _statesController.update(WidgetState.focused, _effectiveFocusNode.hasFocus);
  }

  @override
  void didUpdateWidget(ChronosTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      (oldWidget.controller ?? _internalController)?.removeListener(_handleTextChange);
      if (widget.controller == null) {
        _internalController ??= TextEditingController();
      }
      _effectiveController.addListener(_handleTextChange);
    }
    if (widget.focusNode != oldWidget.focusNode) {
      (oldWidget.focusNode ?? _internalFocusNode)?.removeListener(_handleFocusChange);
      if (widget.focusNode == null) {
        _internalFocusNode ??= FocusNode();
      }
      _effectiveFocusNode.addListener(_handleFocusChange);
    }
    if (widget.enabled != oldWidget.enabled) {
      _statesController.update(WidgetState.disabled, !widget.enabled);
    }
  }

  @override
  void dispose() {
    _effectiveFocusNode.removeListener(_handleFocusChange);
    _effectiveController.removeListener(_handleTextChange);
    _internalController?.dispose();
    _internalFocusNode?.dispose();
    _statesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InteractiveBoundary<InteractionPhase, StandardIntent>(
      explicitState: !widget.enabled ? InteractionPhase.disabled : null,
      stateResolver: (states) => InteractionPhase.resolve(states),
      statesController: _statesController,
      builder: (context, state, dispatch) {
        final projection = projectChronosTextField(widget.tokens, state);

        Widget input = EditableText(
          controller: _effectiveController,
          focusNode: _effectiveFocusNode,
          style: projection.textStyle ?? const TextStyle(),
          cursorColor: widget.tokens.accent,
          backgroundCursorColor: widget.tokens.surface,
          obscureText: widget.obscureText,
          readOnly: !widget.enabled,
        );

        if (widget.placeholder != null && _effectiveController.text.isEmpty) {
          input = Stack(
            alignment: AlignmentDirectional.centerStart,
            children: [
              Text(
                widget.placeholder!,
                style: projection.textStyle?.copyWith(
                  color: widget.tokens.foregroundMuted,
                ),
              ),
              input,
            ],
          );
        }

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.enabled
              ? () {
                  if (!_effectiveFocusNode.hasFocus) {
                    _effectiveFocusNode.requestFocus();
                  }
                }
              : null,
          child: ProjectedSurface(
            projection: projection,
            child: input,
          ),
        );
      },
    );
  }
}
