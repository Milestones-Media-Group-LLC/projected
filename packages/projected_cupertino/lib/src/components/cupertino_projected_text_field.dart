import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';
import '../projectors/cupertino_text_field_projectors.dart';
import '../adapters/cupertino_adapter.dart';

class CupertinoProjectedTextField extends StatefulWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? placeholder;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool obscureText;
  final bool enabled;

  const CupertinoProjectedTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.placeholder,
    this.onChanged,
    this.onSubmitted,
    this.obscureText = false,
    this.enabled = true,
  });

  @override
  State<CupertinoProjectedTextField> createState() =>
      _CupertinoProjectedTextFieldState();
}

class _CupertinoProjectedTextFieldState
    extends State<CupertinoProjectedTextField> {
  TextEditingController? _internalController;
  FocusNode? _internalFocusNode;
  final WidgetStatesController _statesController = WidgetStatesController();

  TextEditingController get _effectiveController =>
      widget.controller ?? _internalController!;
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
      (oldWidget.controller ?? _internalController)?.removeListener(
        _handleTextChange,
      );
      if (widget.controller == null) {
        _internalController ??= TextEditingController();
      }
      _effectiveController.addListener(_handleTextChange);
    }
    if (widget.focusNode != oldWidget.focusNode) {
      (oldWidget.focusNode ?? _internalFocusNode)?.removeListener(
        _handleFocusChange,
      );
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
      cursor: widget.enabled
          ? SystemMouseCursors.text
          : SystemMouseCursors.basic,
      stateResolver: (states) =>
          InteractionPhase.resolve(states, disabled: !widget.enabled),
      statesController: _statesController,
      onIntent: (intent) {
        if (intent is TapIntent &&
            widget.enabled &&
            !_effectiveFocusNode.hasFocus) {
          _effectiveFocusNode.requestFocus();
        }
      },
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
          onChanged: widget.onChanged,
          onSubmitted: widget.onSubmitted,
        );

        // Keep the placeholder in the tree and only toggle its visibility:
        // swapping the Stack in and out would recreate EditableText and drop
        // the input connection after the first keystroke.
        if (widget.placeholder != null) {
          input = Stack(
            alignment: AlignmentDirectional.centerStart,
            children: [
              Visibility(
                visible: _effectiveController.text.isEmpty,
                child: IgnorePointer(
                  child: Text(
                    widget.placeholder!,
                    style: projection.textStyle?.copyWith(
                      color: tokens.onBackground.withAlpha(100),
                    ),
                  ),
                ),
              ),
              input,
            ],
          );
        }

        return ProjectedSurface(
          projection: projection,
          child: Semantics(enabled: widget.enabled, child: input),
        );
      },
    );
  }
}
