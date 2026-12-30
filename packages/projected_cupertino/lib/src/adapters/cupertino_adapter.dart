import 'package:cupertino_ui/cupertino_ui.dart';

import '../tokens/cupertino_tokens.dart';

/// Adapter helpers mapping [CupertinoThemeData] to [CupertinoTokens].
extension CupertinoThemeDataExtension on CupertinoThemeData {
  /// Converts this Cupertino theme into an immutable [CupertinoTokens] value.
  CupertinoTokens toCupertinoTokens() {
    return CupertinoTokens(
      primary: primaryColor,
      onPrimary: CupertinoColors.white,
      background: scaffoldBackgroundColor,
      onBackground: textTheme.textStyle.color ?? CupertinoColors.black,
    );
  }
}
