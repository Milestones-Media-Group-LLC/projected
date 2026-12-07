import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../cache/chronos_projection_matrix.dart';
import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';
import '../projectors/chronos_text_field_projectors.dart';

class ChronosTextField extends StatefulWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? placeholder;
  final bool obscureText;
  final bool enabled;
  final ChronosTokens? tokens;
  final String? semanticLabel;

  const ChronosTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.placeholder,
    this.obscureText = false,
    this.enabled = true,
    this.tokens,
    this.semanticLabel,
  });

  @override
  State<ChronosTextField> createState() => _ChronosTextFieldState();
}

class _ChronosTextFieldState extends State<ChronosTextField> {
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
  void didUpdateWidget(ChronosTextField oldWidget) {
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
    final ChronosTokens effectiveTokens =
        widget.tokens ?? ChronosThemeScope.of(context);
    final matrix = ChronosProjectionMatrix.compute(
      effectiveTokens,
      projectChronosTextField,
      platformTarget: ProjectedPlatformScope.maybeOf(context),
    );

    return Semantics(
      enabled: widget.enabled,
      label: widget.semanticLabel,
      hint: widget.placeholder,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        enableKeyboardActivation: false,
        skipTraversal: true,
        includeSemantics: false,
        mouseCursor: widget.enabled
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
          final projection = matrix.project(effectiveTokens, state);

          Widget input = EditableText(
            controller: _effectiveController,
            focusNode: _effectiveFocusNode,
            style: projection.textStyle ?? const TextStyle(),
            cursorColor: effectiveTokens.accent,
            backgroundCursorColor: effectiveTokens.surface,
            obscureText: widget.obscureText,
            readOnly: !widget.enabled,
          );

          if (widget.placeholder != null && _effectiveController.text.isEmpty) {
            input = Stack(
              alignment: AlignmentDirectional.centerStart,
              children: [
                ExcludeSemantics(
                  child: Text(
                    widget.placeholder!,
                    style: projection.textStyle?.copyWith(
                      color: effectiveTokens.foregroundMuted,
                    ),
                  ),
                ),
                input,
              ],
            );
          }

          return ProjectedSurface(projection: projection, child: input);
        },
      ),
    );
  }
}
