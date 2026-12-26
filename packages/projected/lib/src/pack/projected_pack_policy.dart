import 'package:flutter/widgets.dart';

import '../contracts/projected_state_interface.dart';
import '../extensions/projector_pipeline.dart';
import '../platform/platform_target.dart';
import '../projections/surface_projection.dart';
import 'projected_slot.dart';

@immutable
/// Animation duration and curve policy shared across a [ProjectedThemePack].
class ProjectedMotionPolicy {
  final Duration duration;
  final Curve curve;
  final bool overrideProjectorMotion;

  const ProjectedMotionPolicy({
    this.duration = const Duration(milliseconds: 200),
    this.curve = Curves.easeInOutCubic,
    this.overrideProjectorMotion = false,
  });

  Duration resolveDuration(BuildContext context, {Duration? override}) {
    final bool disableAnimations =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (disableAnimations) {
      return Duration.zero;
    }
    return override ?? duration;
  }

  SurfaceProjection applyTo(SurfaceProjection projection) {
    if (!overrideProjectorMotion) {
      return projection;
    }
    return projection.copyWith(duration: duration, curve: curve);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProjectedMotionPolicy &&
        other.duration == duration &&
        other.curve == curve &&
        other.overrideProjectorMotion == overrideProjectorMotion;
  }

  @override
  int get hashCode => Object.hash(duration, curve, overrideProjectorMotion);
}

/// Function that adapts a [SurfaceProjection] for a specific [PlatformTarget] and slot.
typedef PlatformProjectionAdapter = SurfaceProjection Function(
  SurfaceProjection projection,
  PlatformTarget target,
  ProjectedSlot<ProjectedStateInterface> slot,
);

/// Built-in [PlatformProjectionAdapter] implementations for touch and desktop ergonomics.
abstract final class ProjectedPlatformAdapters {
  static SurfaceProjection standard(
    SurfaceProjection projection,
    PlatformTarget target,
    ProjectedSlot<ProjectedStateInterface> slot,
  ) {
    final EdgeInsetsGeometry? adaptedPadding = scalePaddingForPlatform(
      projection.padding,
      target,
    );
    if (adaptedPadding == projection.padding) {
      return projection;
    }
    return projection.copyWith(padding: adaptedPadding);
  }

  static SurfaceProjection none(
    SurfaceProjection projection,
    PlatformTarget target,
    ProjectedSlot<ProjectedStateInterface> slot,
  ) {
    return projection;
  }
}

@immutable
/// Base class for typed extension objects attached to a [ProjectedThemePack].
abstract class ProjectedPackExtension {
  const ProjectedPackExtension();
}

/// Thrown when a required [ProjectedSlot] is absent from a [ProjectedThemePack].
class ProjectedMissingSlotError extends StateError {
  final String packId;
  final ProjectedSlot<ProjectedStateInterface> slot;

  ProjectedMissingSlotError({required this.packId, required this.slot})
    : super(
        'ProjectedThemePack "$packId" does not define slot "${slot.name}" '
        '(${slot.stateType}), and no fallback pack defines it. '
        'Register "${slot.name}" via registerSlots or provide a fallback pack.',
      );
}

/// Optional metadata, motion, platform adapter, extensions, and fallback
/// settings for [ProjectedThemePack.define] and `customize`.
@immutable
class ProjectedPackOptions {
  final String? displayName;
  final ProjectedMotionPolicy? motion;
  final PlatformProjectionAdapter? platformAdapter;
  final bool clearPlatformAdapter;
  final Iterable<ProjectedPackExtension>? extensions;
  final Object? fallback;
  final bool clearFallback;

  const ProjectedPackOptions({
    this.displayName,
    this.motion,
    this.platformAdapter,
    this.clearPlatformAdapter = false,
    this.extensions,
    this.fallback,
    this.clearFallback = false,
  });
}
