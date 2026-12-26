import 'package:flutter/services.dart' show TextInputAction;
import 'package:flutter/widgets.dart';

import '../intents/standard_intents.dart';
import '../pack/projected_slot.dart';
import '../pack/projected_theme_pack.dart';
import '../pack/projected_theme_pack_scope.dart';
import '../platform/projected_platform_scope.dart';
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
///
/// When [surface] is omitted, resolves [slot] (defaulting to
/// [ProjectedSlots.textField]) from [pack] or the ambient
/// [ProjectedThemePackScope].
class ProjectedTextField extends StatefulWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? placeholder;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final int? maxLines;
  final int? minLines;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Widget? label;
  final String? errorText;
  final TextStyle? errorStyle;
  final Widget? prefix;
  final Widget? suffix;
  final ProjectedTextFieldSurfaceResolver? surface;
  final Color? cursorColor;
  final Color? backgroundCursorColor;
  final TextStyle? placeholderStyle;
  final String? semanticLabel;
  final ProjectedSlot<InteractionPhase>? slot;
  final ProjectedThemePack? pack;

  const ProjectedTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.placeholder,
    this.onChanged,
    this.onSubmitted,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.minLines,
    this.keyboardType,
    this.textInputAction,
    this.label,
    this.errorText,
    this.errorStyle,
    this.prefix,
    this.suffix,
    this.surface,
    this.cursorColor,
    this.backgroundCursorColor,
    this.placeholderStyle,
    this.semanticLabel,
    this.slot,
    this.pack,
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
    if (widget.errorText != null) {
      _statesController.update(WidgetState.error, true);
    }
  }

  void _handleTextChange() => setState(() {});

  void _handleFocusChange() {
    _statesController.update(WidgetState.focused, _effectiveFocusNode.hasFocus);
  }

  void _syncController(ProjectedTextField oldWidget) {
    if (widget.controller == oldWidget.controller) return;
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

  void _syncFocusNode(ProjectedTextField oldWidget) {
    if (widget.focusNode == oldWidget.focusNode) return;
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
    _statesController.update(WidgetState.focused, _effectiveFocusNode.hasFocus);
  }

  @override
  void didUpdateWidget(ProjectedTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncController(oldWidget);
    _syncFocusNode(oldWidget);
    if (widget.enabled != oldWidget.enabled) {
      _statesController.update(WidgetState.disabled, !widget.enabled);
    }
    if ((widget.errorText != null) != (oldWidget.errorText != null)) {
      _statesController.update(WidgetState.error, widget.errorText != null);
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

  Widget _buildEditableInput(SurfaceProjection projection) {
    final Color effectiveCursorColor =
        widget.cursorColor ??
        projection.contentColor ??
        projection.textStyle?.color ??
        const Color(0xFF000000);
    final Color effectiveBgCursorColor =
        widget.backgroundCursorColor ?? const Color(0x88888888);

    Widget input = EditableText(
      controller: _effectiveController,
      focusNode: _effectiveFocusNode,
      style: projection.textStyle ?? const TextStyle(),
      cursorColor: effectiveCursorColor,
      backgroundCursorColor: effectiveBgCursorColor,
      obscureText: widget.obscureText,
      readOnly: !widget.enabled || widget.readOnly,
      maxLines: widget.obscureText ? 1 : widget.maxLines,
      minLines: widget.obscureText ? null : widget.minLines,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
    );

    // Keep the placeholder in the tree and only toggle visibility so
    // EditableText preserves its input connection on the first keystroke.
    if (widget.placeholder != null) {
      final TextStyle? effectivePlaceholderStyle =
          widget.placeholderStyle != null
          ? (projection.textStyle?.merge(widget.placeholderStyle) ??
                widget.placeholderStyle)
          : projection.textStyle?.copyWith(
              color: projection.textStyle?.color?.withAlpha(153),
            );
      input = Stack(
        alignment: AlignmentDirectional.centerStart,
        children: <Widget>[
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

    if (widget.prefix == null && widget.suffix == null) return input;
    return Row(
      children: <Widget>[
        if (widget.prefix != null) ...<Widget>[
          widget.prefix!,
          const SizedBox(width: 8),
        ],
        Expanded(child: input),
        if (widget.suffix != null) ...<Widget>[
          const SizedBox(width: 8),
          widget.suffix!,
        ],
      ],
    );
  }

  ProjectedTextFieldSurfaceResolver _resolveSurface(BuildContext context) {
    if (widget.surface != null) return widget.surface!;
    final ProjectedThemePack activePack =
        widget.pack ?? ProjectedThemePackScope.of(context);
    final ProjectedSlotResolver<InteractionPhase> resolver = activePack
        .resolve<InteractionPhase>(
          widget.slot ?? ProjectedSlots.textField,
          platformTarget: ProjectedPlatformScope.maybeOf(context),
        );
    return resolver.project;
  }

  @override
  Widget build(BuildContext context) {
    final ProjectedTextFieldSurfaceResolver surfaceResolver = _resolveSurface(
      context,
    );
    final Widget field = InteractiveBoundary<InteractionPhase, StandardIntent>(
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
      builder: (context, state, _) {
        final SurfaceProjection projection = surfaceResolver(state);
        return ProjectedSurface(
          projection: projection,
          child: Semantics(
            textField: true,
            readOnly: widget.readOnly,
            enabled: widget.enabled,
            label: widget.semanticLabel,
            hint: widget.placeholder,
            child: _buildEditableInput(projection),
          ),
        );
      },
    );

    if (widget.label == null && widget.errorText == null) return field;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (widget.label != null) ...<Widget>[
          widget.label!,
          const SizedBox(height: 6),
        ],
        field,
        if (widget.errorText != null) ...<Widget>[
          const SizedBox(height: 4),
          Semantics(
            liveRegion: true,
            child: Text(
              widget.errorText!,
              style:
                  widget.errorStyle ??
                  const TextStyle(color: Color(0xFFEF4444), fontSize: 12),
            ),
          ),
        ],
      ],
    );
  }
}
