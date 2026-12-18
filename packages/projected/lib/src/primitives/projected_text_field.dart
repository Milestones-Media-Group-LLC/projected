import 'package:flutter/widgets.dart';

import '../intents/standard_intents.dart';
import '../projections/surface_projection.dart';
import '../state/standard_interaction_phase.dart';
import 'interactive_boundary.dart';
import 'projected_surface.dart';

/// Resolves a [SurfaceProjection] for a text field given the current
/// [InteractionPhase].
typedef ProjectedTextFieldSurfaceResolver = SurfaceProjection Function(
  InteractionPhase state,
);

/// Headless text field primitive managing internal/external
/// [TextEditingController], [FocusNode], and [WidgetStatesController]
/// lifecycles, focus transitions, placeholder visibility stability, and
/// semantics.
class ProjectedTextField extends StatefulWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? placeholder;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool obscureText;
  final bool enabled;
  final ProjectedTextFieldSurfaceResolver surface;
  final Color cursorColor;
  final Color backgroundCursorColor;
  final TextStyle? placeholderStyle;
  final String? semanticLabel;

  const ProjectedTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.placeholder,
    this.onChanged,
    this.onSubmitted,
    this.obscureText = false,
    this.enabled = true,
    required this.surface,
    required this.cursorColor,
    required this.backgroundCursorColor,
    this.placeholderStyle,
    this.semanticLabel,
  });

  @override
  State<ProjectedTextField> createState() => _ProjectedTextFieldState();
}

class _ProjectedTextFieldState extends State<ProjectedTextField> {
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
    if (_effectiveFocusNode.hasFocus) {
      _statesController.update(WidgetState.focused, true);
    }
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
  void didUpdateWidget(ProjectedTextField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.controller != oldWidget.controller) {
      (oldWidget.controller ?? _internalController)?.removeListener(
        _handleTextChange,
      );
      if (widget.controller == null) {
        _internalController ??= TextEditingController();
      } else if (oldWidget.controller == null) {
        _internalController?.dispose();
        _internalController = null;
      }
      _effectiveController.addListener(_handleTextChange);
    }

    if (widget.focusNode != oldWidget.focusNode) {
      (oldWidget.focusNode ?? _internalFocusNode)?.removeListener(
        _handleFocusChange,
      );
      if (widget.focusNode == null) {
        _internalFocusNode ??= FocusNode();
      } else if (oldWidget.focusNode == null) {
        _internalFocusNode?.dispose();
        _internalFocusNode = null;
      }
      _effectiveFocusNode.addListener(_handleFocusChange);
      _statesController.update(
        WidgetState.focused,
        _effectiveFocusNode.hasFocus,
      );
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
      statesController: _statesController,
      skipTraversal: true,
      enableKeyboardActivation: false,
      includeSemantics: false,
      mouseCursor: widget.enabled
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
        final projection = widget.surface(state);

        Widget input = EditableText(
          controller: _effectiveController,
          focusNode: _effectiveFocusNode,
          style: projection.textStyle ?? const TextStyle(),
          cursorColor: widget.cursorColor,
          backgroundCursorColor: widget.backgroundCursorColor,
          obscureText: widget.obscureText,
          readOnly: !widget.enabled,
          onChanged: widget.onChanged,
          onSubmitted: widget.onSubmitted,
        );

        // Keep the placeholder in the tree and only toggle its visibility:
        // swapping the Stack in and out would recreate EditableText and drop
        // the input connection after the first keystroke.
        if (widget.placeholder != null) {
          final effectivePlaceholderStyle = widget.placeholderStyle != null
              ? (projection.textStyle?.merge(widget.placeholderStyle) ??
                    widget.placeholderStyle)
              : projection.textStyle?.copyWith(
                  color: projection.textStyle?.color?.withAlpha(
                    (255 * 0.6).round(),
                  ),
                );

          input = Stack(
            alignment: AlignmentDirectional.centerStart,
            children: [
              Visibility(
                visible: _effectiveController.text.isEmpty,
                child: ExcludeSemantics(
                  child: IgnorePointer(
                    child: Text(
                      widget.placeholder!,
                      style: effectivePlaceholderStyle,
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
          child: Semantics(
            textField: true,
            enabled: widget.enabled,
            label: widget.semanticLabel,
            hint: widget.placeholder,
            child: input,
          ),
        );
      },
    );
  }
}
