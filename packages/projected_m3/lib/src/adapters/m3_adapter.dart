import 'package:material_ui/material_ui.dart';

import '../tokens/m3_color_scheme.dart';

extension M3ColorSchemeExtension on ColorScheme {
  M3ColorScheme toM3Tokens() {
    return M3ColorScheme(
      primary: primary,
      onPrimary: onPrimary,
      secondaryContainer: secondaryContainer,
      onSecondaryContainer: onSecondaryContainer,
      surface: surface,
      onSurface: onSurface,
      outline: outline,
      surfaceContainerHighest: surfaceContainerHighest,
      onSurfaceVariant: onSurfaceVariant,
      primaryContainer: primaryContainer,
      onPrimaryContainer: onPrimaryContainer,
    );
  }
}
