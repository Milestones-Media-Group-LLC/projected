import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';
import '../projectors/cupertino_text_field_projectors.dart';
import '../adapters/cupertino_adapter.dart';

class CupertinoProjectedTextField extends StatefulWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? placeholder;
  final bool obscureText;
  final bool enabled;

  const CupertinoProjectedTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.placeholder,
    this.obscureText = false,
    this.enabled = true,
  });

  @override
  State<CupertinoProjectedTextField> createState() => _CupertinoProjectedTextFieldState();
}

class _CupertinoProjectedTextFieldState extends State<CupertinoProjectedTextField> {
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
  void didUpdateWidget(CupertinoProjectedTextField oldWidget) {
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
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();

    return InteractiveBoundary<InteractionPhase, StandardIntent>(
      explicitState: !widget.enabled ? InteractionPhase.disabled : null,
      stateResolver: (states) => InteractionPhase.resolve(states),
      statesController: _statesController,
      builder: (context, state, dispatch) {
        final projection = projectCupertinoTextField(tokens, state);

        Widget input = EditableText(
          controller: _effectiveController,
          focusNode: _effectiveFocusNode,
          style: projection.textStyle ?? const TextStyle(),
          cursorColor: tokens.primary,
          backgroundCursorColor: tokens.background,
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
                  color: tokens.onBackground.withAlpha(100),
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
