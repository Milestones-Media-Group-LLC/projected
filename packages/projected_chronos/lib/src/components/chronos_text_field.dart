import 'package:flutter/services.dart' show TextInputAction;
import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../cache/chronos_projection_matrix.dart';
import '../projectors/chronos_text_field_projectors.dart';
import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';

/// Pure-Flutter text input field projected from [ChronosTokens].
class ChronosTextField extends StatelessWidget {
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
  final Widget? prefix;
  final Widget? suffix;
  final ChronosTokens? tokens;
  final String? semanticLabel;

  const ChronosTextField({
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
    this.tokens,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        tokens ?? ChronosThemeScope.of(context);
    final matrix = ChronosProjectionMatrix.compute(
      effectiveTokens,
      projectChronosTextField,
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
      errorStyle: TextStyle(color: effectiveTokens.accentDanger, fontSize: 12),
      prefix: prefix,
      suffix: suffix,
      semanticLabel: semanticLabel,
      surface: (state) => matrix.project(effectiveTokens, state),
      cursorColor: effectiveTokens.accent,
      backgroundCursorColor: effectiveTokens.surface,
      placeholderStyle: TextStyle(color: effectiveTokens.foregroundMuted),
    );
  }
}
