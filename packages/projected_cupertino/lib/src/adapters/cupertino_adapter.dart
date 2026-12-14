import 'package:flutter/cupertino.dart';

import '../tokens/cupertino_tokens.dart';

extension CupertinoThemeDataExtension on CupertinoThemeData {
  CupertinoTokens toCupertinoTokens() {
    final onPrimary = primaryColor.computeLuminance() > 0.5
        ? CupertinoColors.black
        : CupertinoColors.white;

    return CupertinoTokens(
      primary: primaryColor,
      onPrimary: onPrimary,
      background: scaffoldBackgroundColor,
      onBackground: textTheme.textStyle.color ?? CupertinoColors.black,
    );
  }
}
