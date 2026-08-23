import 'package:flutter/cupertino.dart';
import '../tokens/cupertino_tokens.dart';

extension CupertinoThemeDataExtension on CupertinoThemeData {
  CupertinoTokens toCupertinoTokens() {
    return CupertinoTokens(
      primary: primaryColor,
      onPrimary: CupertinoColors.white,
      background: scaffoldBackgroundColor,
      onBackground: textTheme.textStyle.color ?? CupertinoColors.black,
    );
  }
}
