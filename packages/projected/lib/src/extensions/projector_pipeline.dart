import 'package:flutter/widgets.dart';

import '../cache/cached_projection_matrix.dart';
import '../contracts/projected_state_interface.dart';
import '../platform/platform_capabilities.dart';
import '../platform/platform_target.dart';
import '../projections/projector.dart';
import '../projections/surface_projection.dart';

part 'projector_modifiers.dart';

/// Value-equatable transform applied on top of a base [Projector] so
/// decorated pipelines retain deterministic O(1) hits in [ProjectionMatrixCache].
@immutable
abstract class ProjectorModifier {
  const ProjectorModifier();

  SurfaceProjection apply(
    SurfaceProjection base,
    ProjectedStateInterface state,
  );
}

/// Value-equatable pairing of a base [Projector] and ordered [modifiers].
///
/// Unlike anonymous closures, two [ComposedProjector] instances constructed
/// with equal [base] tear-offs and equal [modifiers] compare equal and share
/// cached entries in [ProjectionMatrixCache] via [resolveMatrix].
@immutable
class ComposedProjector<TTokens, TState extends ProjectedStateInterface> {
  final Projector<TTokens, TState> base;
  final List<ProjectorModifier> modifiers;

  const ComposedProjector(
    this.base, [
    this.modifiers = const <ProjectorModifier>[],
  ]);

  SurfaceProjection call(TTokens tokens, TState state) {
    SurfaceProjection result = base(tokens, state);
    for (final ProjectorModifier modifier in modifiers) {
      result = modifier.apply(result, state);
    }
    return result;
  }

  ComposedProjector<TTokens, TState> withModifier(ProjectorModifier modifier) {
    return ComposedProjector<TTokens, TState>(base, <ProjectorModifier>[
      ...modifiers,
      modifier,
    ]);
  }

  CachedProjectionMatrix<TTokens, TState> resolveMatrix({
    required TTokens tokens,
    required Iterable<TState> states,
    Object? variantKey,
    ProjectionMatrixCache? cache,
  }) {
    return CachedProjectionMatrix.resolve<TTokens, TState>(
      tokens: tokens,
      projector: base,
      states: states,
      variantKey: (this, variantKey),
      cache: cache,
      projectorBuilder: () => call,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ComposedProjector<TTokens, TState> || other.base != base) {
      return false;
    }
    if (other.modifiers.length != modifiers.length) return false;
    for (int i = 0; i < modifiers.length; i++) {
      if (other.modifiers[i] != modifiers[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(base, Object.hashAll(modifiers));
}

/// Fluent modifier chaining helpers for [Projector] functions.
extension ProjectorFluentPipeline<
  TTokens,
  TState extends ProjectedStateInterface
>
    on Projector<TTokens, TState> {
  ComposedProjector<TTokens, TState> compose([
    List<ProjectorModifier> modifiers = const <ProjectorModifier>[],
  ]) => ComposedProjector<TTokens, TState>(this, modifiers);

  Projector<TTokens, TState> asDense({
    EdgeInsetsGeometry? padding,
    double? fontSize,
  }) => ComposedProjector<TTokens, TState>(this, <ProjectorModifier>[
    DenseModifier(padding: padding, fontSize: fontSize),
  ]).call;

  Projector<TTokens, TState> asDanger({Color? customDangerColor}) =>
      ComposedProjector<TTokens, TState>(this, <ProjectorModifier>[
        DangerModifier(
          customDangerColor: customDangerColor ?? const Color(0xFFBA1A1A),
        ),
      ]).call;

  Projector<TTokens, TState> withRadius(double radius) =>
      ComposedProjector<TTokens, TState>(this, <ProjectorModifier>[
        RadiusModifier(radius),
      ]).call;

  Projector<TTokens, TState> withScale(double pressedScale) =>
      ComposedProjector<TTokens, TState>(this, <ProjectorModifier>[
        PressedScaleModifier(pressedScale),
      ]).call;

  Projector<TTokens, TState> forPlatform(
    PlatformTarget target, {
    PlatformPaddingConfig config = const PlatformPaddingConfig(),
  }) => ComposedProjector<TTokens, TState>(this, <ProjectorModifier>[
    PlatformModifier(target, config: config),
  ]).call;
}

EdgeInsetsGeometry? scalePaddingForPlatform(
  EdgeInsetsGeometry? padding,
  PlatformTarget target, {
  PlatformPaddingConfig config = const PlatformPaddingConfig(),
}) {
  return switch (target.input) {
    InputModality.touch =>
      config.touchPadding ??
          _scalePadding(
            padding,
            horizontal: config.touchPaddingScale ?? 1.0,
            vertical: config.touchPaddingScale ?? 1.25,
          ),
    InputModality.precisionMouse =>
      config.mousePadding ??
          _scalePadding(
            padding,
            horizontal: config.mousePaddingScale ?? 0.85,
            vertical: config.mousePaddingScale ?? 0.80,
          ),
    InputModality.gamepadOrRemote =>
      config.gamepadPadding ??
          _scalePadding(
            padding,
            horizontal: config.gamepadPaddingScale ?? 1.20,
            vertical: config.gamepadPaddingScale ?? 1.30,
          ),
  };
}

EdgeInsetsGeometry? _scalePadding(
  EdgeInsetsGeometry? padding, {
  required double horizontal,
  required double vertical,
}) {
  if (padding == null) return null;
  if (padding is EdgeInsets) {
    return EdgeInsets.fromLTRB(
      padding.left * horizontal,
      padding.top * vertical,
      padding.right * horizontal,
      padding.bottom * vertical,
    );
  }
  if (padding is EdgeInsetsDirectional) {
    return EdgeInsetsDirectional.fromSTEB(
      padding.start * horizontal,
      padding.top * vertical,
      padding.end * horizontal,
      padding.bottom * vertical,
    );
  }
  return padding;
}
