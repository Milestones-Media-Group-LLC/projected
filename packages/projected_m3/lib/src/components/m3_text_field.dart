import 'package:flutter/services.dart' show TextInputAction;
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme;
import 'package:projected/projected.dart';

import '../adapters/m3_adapter.dart';
import '../cache/m3_projection_matrix.dart';
import '../projectors/m3_text_field_projectors.dart';
import '../tokens/m3_color_scheme.dart';

class M3TextField extends StatelessWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? placeholder;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Projector<M3ColorScheme, InteractionPhase> _baseProjector;
  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final int? maxLines;
  final int? minLines;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Widget? label;
  final String? errorText;
  final Widget? prefix;
  final Widget? suffix;
  final String? semanticLabel;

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
