import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:projected/projected.dart';

import '../adapters/cupertino_adapter.dart';
import '../cache/cupertino_projection_matrix.dart';
import '../projectors/cupertino_text_field_projectors.dart';

class CupertinoProjectedTextField extends StatelessWidget {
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
  final String? semanticLabel;

  const CupertinoProjectedTextField({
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
  });

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();
    final matrix = CupertinoProjectionMatrix.compute(
      tokens,
      projectCupertinoTextField,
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
      errorStyle: const TextStyle(
        color: CupertinoColors.systemRed,
        fontSize: 12,
      ),
      prefix: prefix,
      suffix: suffix,
      semanticLabel: semanticLabel,
      surface: (state) => matrix.project(tokens, state),
      cursorColor: tokens.primary,
      backgroundCursorColor: tokens.background,
      placeholderStyle: TextStyle(color: tokens.onBackground.withAlpha(100)),
    );
  }
}
