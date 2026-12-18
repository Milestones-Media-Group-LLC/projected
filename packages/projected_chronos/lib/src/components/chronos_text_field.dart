import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../cache/chronos_projection_matrix.dart';
import '../projectors/chronos_text_field_projectors.dart';
import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';

class ChronosTextField extends StatelessWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? placeholder;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool obscureText;
  final bool enabled;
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
      semanticLabel: semanticLabel,
      surface: (state) => matrix.project(effectiveTokens, state),
      cursorColor: effectiveTokens.accent,
      backgroundCursorColor: effectiveTokens.surface,
      placeholderStyle: TextStyle(color: effectiveTokens.foregroundMuted),
    );
  }
}
