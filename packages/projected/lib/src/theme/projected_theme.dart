import 'package:flutter/widgets.dart';

/// Generic [InheritedWidget] exposing immutable design tokens of type [TTokens].
class ProjectedTheme<TTokens> extends InheritedWidget {
  final TTokens tokens;

  const ProjectedTheme({super.key, required this.tokens, required super.child});

  static TTokens? maybeOf<TTokens>(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<ProjectedTheme<TTokens>>()
        ?.tokens;
  }

  static TTokens of<TTokens>(BuildContext context, {TTokens? fallback}) {
    final TTokens? resolved = maybeOf<TTokens>(context);
    if (resolved != null) {
      return resolved;
    }
    if (fallback != null) {
      return fallback;
    }
    throw FlutterError(
      'ProjectedTheme.of<$TTokens>() called with a context that does not contain a ProjectedTheme<$TTokens>.',
    );
  }

  @override
  bool updateShouldNotify(ProjectedTheme<TTokens> oldWidget) {
    return tokens != oldWidget.tokens;
  }
}
