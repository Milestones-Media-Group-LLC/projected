import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../projectors/chronos_text_field_projectors.dart';
import '../tokens/chronos_tokens.dart';

class ChronosTextField extends StatelessWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? placeholder;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool obscureText;
  final bool enabled;
  final ChronosTokens tokens;

  const ChronosTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.placeholder,
    this.onChanged,
    this.onSubmitted,
    this.obscureText = false,
    this.enabled = true,
    required this.tokens,
  });

  @override
  Widget build(BuildContext context) {
    return ProjectedTextField(
      controller: controller,
      focusNode: focusNode,
      placeholder: placeholder,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      obscureText: obscureText,
      enabled: enabled,
      surface: (state) => projectChronosTextField(tokens, state),
      cursorColor: tokens.accent,
      backgroundCursorColor: tokens.surface,
      placeholderStyle: TextStyle(color: tokens.foregroundMuted),
    );
  }
}
