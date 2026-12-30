import 'package:flutter/services.dart' show TextInputAction;
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme;
import 'package:projected/projected.dart';

import '../adapters/m3_adapter.dart';
import '../cache/m3_projection_matrix.dart';
import '../projectors/m3_text_field_projectors.dart';
import '../tokens/m3_color_scheme.dart';

/// Material 3 text input field built on [ProjectedTextField].
class M3TextField extends StatelessWidget {
  /// Controller managing the edited text and selection.
  final TextEditingController? controller;

  /// Focus node governing keyboard focus for this field.
  final FocusNode? focusNode;

  /// Hint text shown when the field is empty.
  final String? placeholder;

  /// Callback invoked whenever the input text changes.
  final ValueChanged<String>? onChanged;

  /// Callback invoked when the user submits the field.
  final ValueChanged<String>? onSubmitted;

  final Projector<M3ColorScheme, InteractionPhase> _baseProjector;

  /// Whether entered characters are obscured.
  final bool obscureText;

  /// Whether the field accepts user interaction.
  final bool enabled;

  /// Whether the text can be edited by the user.
  final bool readOnly;

  /// Maximum number of lines to display.
  final int? maxLines;

  /// Minimum number of lines to reserve vertically.
  final int? minLines;

  /// Keyboard layout requested when the field gains focus.
  final TextInputType? keyboardType;

  /// Action button label shown on the soft keyboard.
  final TextInputAction? textInputAction;

  /// Optional label widget displayed with the field.
  final Widget? label;

  /// Validation error message shown beneath the field.
  final String? errorText;

  /// Optional widget placed before the input text.
  final Widget? prefix;

  /// Optional widget placed after the input text.
  final Widget? suffix;

  /// Optional accessibility label describing the input field.
  final String? semanticLabel;

  /// Creates a filled Material 3 text field using [projectM3FilledTextField].
  const M3TextField.filled({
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
    this.prefix,
    this.suffix,
    this.semanticLabel,
  }) : _baseProjector = projectM3FilledTextField;

  /// Creates an outlined Material 3 text field using
  /// [projectM3OutlinedTextField].
  const M3TextField.outlined({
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
    this.prefix,
    this.suffix,
    this.semanticLabel,
  }) : _baseProjector = projectM3OutlinedTextField;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = colorScheme.toM3Tokens();
    final matrix = M3ProjectionMatrix.compute(
      tokens,
      _baseProjector,
      platformTarget: ProjectedPlatformScope.maybeOf(context),
    );

    return ProjectedTextField(
      controller: controller,
      focusNode: focusNode,
      placeholder: placeholder,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      obscureText: obscureText,
      enabled: enabled,
      readOnly: readOnly,
      maxLines: maxLines,
      minLines: minLines,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      label: label,
      errorText: errorText,
      errorStyle: TextStyle(color: colorScheme.error, fontSize: 12),
      prefix: prefix,
      suffix: suffix,
      semanticLabel: semanticLabel,
      surface: (state) => matrix.project(tokens, state),
      cursorColor: tokens.primary,
      backgroundCursorColor: tokens.surface,
      placeholderStyle: TextStyle(
        color: tokens.onSurface.withAlpha((255 * 0.6).round()),
      ),
    );
  }
}
