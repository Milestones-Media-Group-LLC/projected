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
  final String? semanticLabel;

  const M3TextField._({
    super.key,
    this.controller,
    this.focusNode,
    this.placeholder,
    this.onChanged,
    this.onSubmitted,
    required this._baseProjector,
    this.obscureText = false,
    this.enabled = true,
    this.semanticLabel,
  });

  factory M3TextField.filled({
    Key? key,
    TextEditingController? controller,
    FocusNode? focusNode,
    String? placeholder,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    bool obscureText = false,
    bool enabled = true,
    String? semanticLabel,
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
      semanticLabel: semanticLabel,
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
    String? semanticLabel,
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
      semanticLabel: semanticLabel,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();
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
