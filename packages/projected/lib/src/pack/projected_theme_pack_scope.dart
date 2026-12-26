import 'package:flutter/widgets.dart';

import '../cache/cached_projection_matrix.dart';
import '../contracts/projected_state_interface.dart';
import '../platform/platform_target.dart';
import '../platform/projected_platform_scope.dart';
import '../projections/surface_projection.dart';
import '../theme/projected_theme.dart';
import 'projected_pack_policy.dart';
import 'projected_slot.dart';
import 'projected_theme_pack.dart';

/// [InheritedWidget] supplying an ambient [ProjectedThemePack] to a widget subtree.
class ProjectedThemePackScope extends InheritedWidget {
  final ProjectedThemePack pack;

  const ProjectedThemePackScope({
    super.key,
    required this.pack,
    required super.child,
  });

  static ProjectedThemePack? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<ProjectedThemePackScope>()
        ?.pack;
  }

  static ProjectedThemePack of(BuildContext context) {
    final ProjectedThemePack? resolved = maybeOf(context);
    if (resolved != null) {
      return resolved;
    }
    throw FlutterError(
      'ProjectedThemePackScope.of() called with a context that does not contain a ProjectedThemePackScope.\n'
      'Wrap your subtree in ProjectedThemePackScope(pack: ..., child: ...) or pass an explicit pack parameter.',
    );
  }

  static TTokens? maybeTokensOf<TTokens extends Object>(BuildContext context) {
    final ProjectedThemePack? pack = maybeOf(context);
    final TTokens? fromPack = pack?.tokensAs<TTokens>();
    if (fromPack != null) {
      return fromPack;
    }
    return ProjectedTheme.maybeOf<TTokens>(context);
  }

  static TTokens tokensOf<TTokens extends Object>(
    BuildContext context, {
    TTokens? fallback,
  }) {
    final TTokens? resolved = maybeTokensOf<TTokens>(context);
    if (resolved != null) {
      return resolved;
    }
    if (fallback != null) {
      return fallback;
    }
    throw FlutterError(
      'ProjectedThemePackScope.tokensOf<$TTokens>() could not find tokens in ProjectedThemePackScope or ProjectedTheme<$TTokens>.',
    );
  }

  static T? extensionOf<T extends ProjectedPackExtension>(
    BuildContext context,
  ) {
    return maybeOf(context)?.extension<T>();
  }

  @override
  bool updateShouldNotify(ProjectedThemePackScope oldWidget) {
    return pack != oldWidget.pack;
  }
}

/// Convenience [BuildContext] getters for looking up the ambient [ProjectedThemePack].
extension ProjectedThemePackContext on BuildContext {
  ProjectedThemePack get projectedPack => ProjectedThemePackScope.of(this);

  ProjectedThemePack? get maybeProjectedPack =>
      ProjectedThemePackScope.maybeOf(this);

  ProjectedSlotResolver<TState>
  resolveSlot<TState extends ProjectedStateInterface>(
    ProjectedSlot<TState> slot, {
    Iterable<TState>? states,
    ProjectedThemePack? pack,
    PlatformTarget? platformTarget,
    ProjectionMatrixCache? cache,
  }) {
    final ProjectedThemePack activePack =
        pack ?? ProjectedThemePackScope.of(this);
    final PlatformTarget? effectiveTarget =
        platformTarget ?? ProjectedPlatformScope.maybeOf(this);
    return activePack.resolve<TState>(
      slot,
      states: states,
      platformTarget: effectiveTarget,
      cache: cache,
    );
  }

  SurfaceProjection projectSlot<TState extends ProjectedStateInterface>(
    ProjectedSlot<TState> slot,
    TState state, {
    ProjectedThemePack? pack,
    PlatformTarget? platformTarget,
    ProjectionMatrixCache? cache,
  }) {
    final ProjectedThemePack activePack =
        pack ?? ProjectedThemePackScope.of(this);
    final PlatformTarget? effectiveTarget =
        platformTarget ?? ProjectedPlatformScope.maybeOf(this);
    return activePack.project<TState>(
      slot,
      state,
      platformTarget: effectiveTarget,
      cache: cache,
    );
  }
}
