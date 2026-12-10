import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../tokens/m3_color_scheme.dart';
import '../projectors/m3_text_field_projectors.dart';
import '../cache/m3_projection_matrix.dart';
import '../adapters/m3_adapter.dart';
import 'package:flutter/material.dart' show Theme;

class M3TextField extends StatefulWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? placeholder;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Projector<M3ColorScheme, InteractionPhase> _baseProjector;
  final bool obscureText;
  final bool enabled;

  const M3TextField._({
    super.key,
    this.controller,
    this.focusNode,
    this.placeholder,
    this.onChanged,
    this.onSubmitted,
    required Projector<M3ColorScheme, InteractionPhase> baseProjector,
    this.obscureText = false,
    this.enabled = true,
  }) : _baseProjector = baseProjector;

  factory M3TextField.filled({
    Key? key,
    TextEditingController? controller,
    FocusNode? focusNode,
    String? placeholder,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    bool obscureText = false,
    bool enabled = true,
  }) {
    return M3TextField._(
      key: key,
      controller: controller,
      focusNode: focusNode,
      placeholder: placeholder,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      baseProjector: projectM3FilledTextField,
      obscureText: obscureText,
      enabled: enabled,
    );
  }

  factory M3TextField.outlined({
    Key? key,
    TextEditingController? controller,
    FocusNode? focusNode,
    String? placeholder,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    bool obscureText = false,
    bool enabled = true,
  }) {
    return M3TextField._(
      key: key,
      controller: controller,
      focusNode: focusNode,
      placeholder: placeholder,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      baseProjector: projectM3OutlinedTextField,
      obscureText: obscureText,
      enabled: enabled,
    );
  }

  @override
  State<M3TextField> createState() => _M3TextFieldState();
}

class _M3TextFieldState extends State<M3TextField> {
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

  @override
  void didUpdateWidget(M3TextField oldWidget) {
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

  void _handleFocusChange() {
    _statesController.update(WidgetState.focused, _effectiveFocusNode.hasFocus);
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
    final tokens = Theme.of(context).colorScheme.toM3Tokens();
    final matrix = M3ProjectionMatrix.compute(tokens, widget._baseProjector);

    // Create an O(1) projector using the matrix
    SurfaceProjection cachedProjector(M3ColorScheme t, InteractionPhase s) =>
        matrix.project(t, s);

    return InteractiveBoundary<InteractionPhase, StandardIntent>(
      statesController: _statesController,
      cursor: widget.enabled
          ? SystemMouseCursors.text
          : SystemMouseCursors.basic,
      stateResolver: (states) =>
          InteractionPhase.resolve(states, disabled: !widget.enabled),
      onIntent: (intent) {
        if (intent is TapIntent &&
            widget.enabled &&
            !_effectiveFocusNode.hasFocus) {
          _effectiveFocusNode.requestFocus();
        }
      },
      builder: (context, state, dispatch) {
        final projection = cachedProjector(tokens, state);

        Widget input = EditableText(
          controller: _effectiveController,
          focusNode: _effectiveFocusNode,
          style: projection.textStyle ?? const TextStyle(),
          cursorColor: tokens.primary,
          backgroundCursorColor: tokens.surface,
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
                      color:
                          projection.textStyle?.color?.withAlpha(
                            (255 * 0.6).round(),
                          ) ??
                          tokens.onSurface.withAlpha((255 * 0.6).round()),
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
