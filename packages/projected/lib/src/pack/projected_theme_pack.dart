import 'package:flutter/foundation.dart' show mapEquals;
import 'package:flutter/widgets.dart';

import '../cache/cached_projection_matrix.dart';
import '../contracts/projected_state_interface.dart';
import '../platform/platform_target.dart';
import '../projections/projector.dart';
import '../projections/surface_projection.dart';
import 'projected_pack_policy.dart';
import 'projected_slot.dart';

typedef ProjectedPartBuilder<TTokens, TData> =
    Widget Function(BuildContext context, TTokens tokens, TData data);

class ProjectedSlotRegistry<TTokens> {
  final Map<ProjectedSlot<ProjectedStateInterface>, _SlotEntry<TTokens>>
  _entries;

  ProjectedSlotRegistry._([
    Map<ProjectedSlot<ProjectedStateInterface>, _SlotEntry<TTokens>>? seed,
  ]) : _entries = seed != null
           ? Map<
               ProjectedSlot<ProjectedStateInterface>,
               _SlotEntry<TTokens>
             >.of(seed)
           : <ProjectedSlot<ProjectedStateInterface>, _SlotEntry<TTokens>>{};

  void register<TState extends ProjectedStateInterface>(
    ProjectedSlot<TState> slot,
    Projector<TTokens, TState> projector,
  ) {
    _entries[slot] = _TypedSlotEntry<TTokens, TState>(
      slot: slot,
      projector: projector,
    );
  }

  Map<ProjectedSlot<ProjectedStateInterface>, _SlotEntry<TTokens>> _build() {
    return Map<
      ProjectedSlot<ProjectedStateInterface>,
      _SlotEntry<TTokens>
    >.unmodifiable(_entries);
  }
}

class ProjectedPartRegistry<TTokens> {
  final Map<ProjectedPartSlot<Object?>, _PartEntry<TTokens>> _entries;

  ProjectedPartRegistry._([
    Map<ProjectedPartSlot<Object?>, _PartEntry<TTokens>>? seed,
  ]) : _entries = seed != null
           ? Map<ProjectedPartSlot<Object?>, _PartEntry<TTokens>>.of(seed)
           : <ProjectedPartSlot<Object?>, _PartEntry<TTokens>>{};

  void register<TData>(
    ProjectedPartSlot<TData> part,
    ProjectedPartBuilder<TTokens, TData> builder,
  ) {
    _entries[part] = _TypedPartEntry<TTokens, TData>(
      part: part,
      builder: builder,
    );
  }

  Map<ProjectedPartSlot<Object?>, _PartEntry<TTokens>> _build() {
    return Map<ProjectedPartSlot<Object?>, _PartEntry<TTokens>>.unmodifiable(
      _entries,
    );
  }
}

@immutable
class ProjectedSlotResolver<TState extends ProjectedStateInterface> {
  final SurfaceProjection Function(TState state) _project;

  const ProjectedSlotResolver._(this._project);

  SurfaceProjection call(TState state) => _project(state);

  SurfaceProjection project(TState state) => _project(state);
}

@immutable
abstract class ProjectedThemePack {
  const ProjectedThemePack();

  String get id;
  String get displayName;
  Object get tokens;
  ProjectedMotionPolicy get motion;
  PlatformProjectionAdapter? get platformAdapter;
  ProjectedThemePack? get fallback;

  Set<ProjectedSlot<ProjectedStateInterface>> get registeredSlots;

  bool hasSlot(ProjectedSlot<ProjectedStateInterface> slot);

  bool hasPart(ProjectedPartSlot<Object?> part);

  TTarget? tokensAs<TTarget extends Object>();

  ProjectedSlotResolver<TState> resolve<TState extends ProjectedStateInterface>(
    ProjectedSlot<TState> slot, {
    Iterable<TState>? states,
    PlatformTarget? platformTarget,
    ProjectionMatrixCache? cache,
  });

  SurfaceProjection project<TState extends ProjectedStateInterface>(
    ProjectedSlot<TState> slot,
    TState state, {
    PlatformTarget? platformTarget,
    ProjectionMatrixCache? cache,
  });

  Widget? buildPart<TData>(
    ProjectedPartSlot<TData> part,
    BuildContext context,
    TData data,
  );

  Widget wrapSurfaceChrome(
    BuildContext context, {
    required ProjectedSlot<ProjectedStateInterface> slot,
    required SurfaceProjection projection,
    required ProjectedStateInterface state,
    required Widget child,
  }) {
    return buildPart<ProjectedSurfaceChromeData>(
          ProjectedParts.surfaceChrome,
          context,
          ProjectedSurfaceChromeData(
            slot: slot,
            projection: projection,
            state: state,
            child: child,
          ),
        ) ??
        child;
  }

  T? extension<T extends ProjectedPackExtension>();

  static TypedProjectedThemePack<TTokens> define<TTokens extends Object>({
    required String id,
    required TTokens tokens,
    String? displayName,
    ProjectedMotionPolicy motion = const ProjectedMotionPolicy(),
    PlatformProjectionAdapter? platformAdapter =
        ProjectedPlatformAdapters.standard,
    void Function(ProjectedSlotRegistry<TTokens> slots)? registerSlots,
    void Function(ProjectedPartRegistry<TTokens> parts)? registerParts,
    Iterable<ProjectedPackExtension> extensions =
        const <ProjectedPackExtension>[],
    ProjectedThemePack? fallback,
  }) {
    final ProjectedSlotRegistry<TTokens> slotRegistry =
        ProjectedSlotRegistry<TTokens>._();
    registerSlots?.call(slotRegistry);

    final ProjectedPartRegistry<TTokens> partRegistry =
        ProjectedPartRegistry<TTokens>._();
    registerParts?.call(partRegistry);

    final Map<Type, ProjectedPackExtension> extMap =
        <Type, ProjectedPackExtension>{
          for (final ProjectedPackExtension ext in extensions)
            ext.runtimeType: ext,
        };

    return TypedProjectedThemePack<TTokens>._(
      id: id,
      displayName: displayName ?? id,
      tokens: tokens,
      motion: motion,
      platformAdapter: platformAdapter,
      fallback: fallback,
      slots: slotRegistry._build(),
      parts: partRegistry._build(),
      extensions: Map<Type, ProjectedPackExtension>.unmodifiable(extMap),
    );
  }
}

@immutable
class TypedProjectedThemePack<TTokens extends Object>
    extends ProjectedThemePack {
  @override
  final String id;

  @override
  final String displayName;

  @override
  final TTokens tokens;

  @override
  final ProjectedMotionPolicy motion;

  @override
  final PlatformProjectionAdapter? platformAdapter;

  @override
  final ProjectedThemePack? fallback;

  final Map<ProjectedSlot<ProjectedStateInterface>, _SlotEntry<TTokens>> _slots;
  final Map<ProjectedPartSlot<Object?>, _PartEntry<TTokens>> _parts;
  final Map<Type, ProjectedPackExtension> _extensions;

  const TypedProjectedThemePack._({
    required this.id,
    required this.displayName,
    required this.tokens,
    required this.motion,
    required this.platformAdapter,
    required this.fallback,
    required Map<ProjectedSlot<ProjectedStateInterface>, _SlotEntry<TTokens>>
    slots,
    required Map<ProjectedPartSlot<Object?>, _PartEntry<TTokens>> parts,
    required Map<Type, ProjectedPackExtension> extensions,
  }) : _slots = slots,
       _parts = parts,
       _extensions = extensions;

  @override
  Set<ProjectedSlot<ProjectedStateInterface>> get registeredSlots {
    if (fallback == null) {
      return _slots.keys.toSet();
    }
    return <ProjectedSlot<ProjectedStateInterface>>{
      ..._slots.keys,
      ...fallback!.registeredSlots,
    };
  }

  @override
  bool hasSlot(ProjectedSlot<ProjectedStateInterface> slot) {
    return _slots.containsKey(slot) || (fallback?.hasSlot(slot) ?? false);
  }

  @override
  bool hasPart(ProjectedPartSlot<Object?> part) {
    return _parts.containsKey(part) || (fallback?.hasPart(part) ?? false);
  }

  @override
  TTarget? tokensAs<TTarget extends Object>() {
    final Object tokenObj = tokens;
    if (tokenObj is TTarget) {
      return tokenObj;
    }
    return fallback?.tokensAs<TTarget>();
  }

  @override
  ProjectedSlotResolver<TState> resolve<TState extends ProjectedStateInterface>(
    ProjectedSlot<TState> slot, {
    Iterable<TState>? states,
    PlatformTarget? platformTarget,
    ProjectionMatrixCache? cache,
  }) {
    final _SlotEntry<TTokens>? entry = _slots[slot];
    if (entry != null) {
      return entry.resolve<TState>(
        packId: id,
        tokens: tokens,
        motion: motion,
        platformAdapter: platformAdapter,
        platformTarget: platformTarget,
        states: states,
        cache: cache,
      );
    }
    if (fallback != null) {
      return fallback!.resolve<TState>(
        slot,
        states: states,
        platformTarget: platformTarget,
        cache: cache,
      );
    }
    throw ProjectedMissingSlotError(packId: id, slot: slot);
  }

  @override
  SurfaceProjection project<TState extends ProjectedStateInterface>(
    ProjectedSlot<TState> slot,
    TState state, {
    PlatformTarget? platformTarget,
    ProjectionMatrixCache? cache,
  }) {
    return resolve<TState>(
      slot,
      states: slot.defaultStates ?? <TState>[state],
      platformTarget: platformTarget,
      cache: cache,
    ).project(state);
  }

  @override
  Widget? buildPart<TData>(
    ProjectedPartSlot<TData> part,
    BuildContext context,
    TData data,
  ) {
    final _PartEntry<TTokens>? entry = _parts[part];
    if (entry != null) {
      return entry.build<TData>(context, tokens, data);
    }
    return fallback?.buildPart<TData>(part, context, data);
  }

  @override
  T? extension<T extends ProjectedPackExtension>() {
    final ProjectedPackExtension? local = _extensions[T];
    if (local is T) {
      return local;
    }
    return fallback?.extension<T>();
  }

  TypedProjectedThemePack<TTokens> customize({
    String? id,
    String? displayName,
    TTokens? tokens,
    ProjectedMotionPolicy? motion,
    PlatformProjectionAdapter? platformAdapter,
    bool clearPlatformAdapter = false,
    void Function(ProjectedSlotRegistry<TTokens> slots)? registerSlots,
    void Function(ProjectedPartRegistry<TTokens> parts)? registerParts,
    Iterable<ProjectedPackExtension>? extensions,
    ProjectedThemePack? fallback,
    bool clearFallback = false,
  }) {
    final ProjectedSlotRegistry<TTokens> slotRegistry =
        ProjectedSlotRegistry<TTokens>._(_slots);
    registerSlots?.call(slotRegistry);

    final ProjectedPartRegistry<TTokens> partRegistry =
        ProjectedPartRegistry<TTokens>._(_parts);
    registerParts?.call(partRegistry);

    final Map<Type, ProjectedPackExtension> nextExtensions =
        <Type, ProjectedPackExtension>{..._extensions};
    if (extensions != null) {
      for (final ProjectedPackExtension ext in extensions) {
        nextExtensions[ext.runtimeType] = ext;
      }
    }

    return TypedProjectedThemePack<TTokens>._(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      tokens: tokens ?? this.tokens,
      motion: motion ?? this.motion,
      platformAdapter: clearPlatformAdapter
          ? null
          : (platformAdapter ?? this.platformAdapter),
      fallback: clearFallback ? null : (fallback ?? this.fallback),
      slots: slotRegistry._build(),
      parts: partRegistry._build(),
      extensions: Map<Type, ProjectedPackExtension>.unmodifiable(
        nextExtensions,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TypedProjectedThemePack<TTokens> &&
        other.id == id &&
        other.displayName == displayName &&
        other.tokens == tokens &&
        other.motion == motion &&
        other.platformAdapter == platformAdapter &&
        other.fallback == fallback &&
        mapEquals(other._slots, _slots) &&
        mapEquals(other._parts, _parts) &&
        mapEquals(other._extensions, _extensions);
  }

  @override
  int get hashCode => Object.hash(
    TTokens,
    id,
    displayName,
    tokens,
    motion,
    platformAdapter,
    fallback,
    Object.hashAllUnordered(_slots.values),
    Object.hashAllUnordered(_parts.values),
    Object.hashAllUnordered(_extensions.values),
  );
}

@immutable
abstract class _SlotEntry<TTokens> {
  const _SlotEntry();

  ProjectedSlotResolver<TReq> resolve<TReq extends ProjectedStateInterface>({
    required String packId,
    required TTokens tokens,
    required ProjectedMotionPolicy motion,
    required PlatformProjectionAdapter? platformAdapter,
    required PlatformTarget? platformTarget,
    required Iterable<TReq>? states,
    required ProjectionMatrixCache? cache,
  });
}

@immutable
class _TypedSlotEntry<TTokens, TState extends ProjectedStateInterface>
    extends _SlotEntry<TTokens> {
  final ProjectedSlot<TState> slot;
  final Projector<TTokens, TState> projector;

  const _TypedSlotEntry({required this.slot, required this.projector});

  @override
  ProjectedSlotResolver<TReq> resolve<TReq extends ProjectedStateInterface>({
    required String packId,
    required TTokens tokens,
    required ProjectedMotionPolicy motion,
    required PlatformProjectionAdapter? platformAdapter,
    required PlatformTarget? platformTarget,
    required Iterable<TReq>? states,
    required ProjectionMatrixCache? cache,
  }) {
    final Iterable<TState> effectiveStates;
    if (states != null) {
      effectiveStates = states.whereType<TState>();
    } else if (slot.defaultStates != null) {
      effectiveStates = slot.defaultStates!;
    } else {
      effectiveStates = const <Never>[];
    }

    final _PackVariantKey variantKey = _PackVariantKey(
      packId: packId,
      slot: slot,
      platformTarget: platformTarget,
      motion: motion,
      platformAdapter: platformAdapter,
    );

    final CachedProjectionMatrix<TTokens, TState> matrix =
        CachedProjectionMatrix.resolve<TTokens, TState>(
          tokens: tokens,
          projector: projector,
          states: effectiveStates,
          variantKey: variantKey,
          cache: cache,
          projectorBuilder: () => (TTokens activeTokens, TState activeState) {
            SurfaceProjection projection = projector(activeTokens, activeState);
            projection = motion.applyTo(projection);
            if (platformTarget != null && platformAdapter != null) {
              projection = platformAdapter(projection, platformTarget, slot);
            }
            return projection;
          },
        );

    return ProjectedSlotResolver<TReq>._(
      (TReq state) => matrix.project(tokens, state as TState),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is _TypedSlotEntry<TTokens, TState> &&
        other.slot == slot &&
        other.projector == projector;
  }

  @override
  int get hashCode => Object.hash(slot, projector);
}

@immutable
abstract class _PartEntry<TTokens> {
  const _PartEntry();

  Widget build<TReq>(BuildContext context, TTokens tokens, TReq data);
}

@immutable
class _TypedPartEntry<TTokens, TData> extends _PartEntry<TTokens> {
  final ProjectedPartSlot<TData> part;
  final ProjectedPartBuilder<TTokens, TData> builder;

  const _TypedPartEntry({required this.part, required this.builder});

  @override
  Widget build<TReq>(BuildContext context, TTokens tokens, TReq data) {
    return builder(context, tokens, data as TData);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is _TypedPartEntry<TTokens, TData> &&
        other.part == part &&
        other.builder == builder;
  }

  @override
  int get hashCode => Object.hash(part, builder);
}

@immutable
class _PackVariantKey {
  final String packId;
  final ProjectedSlot<ProjectedStateInterface> slot;
  final PlatformTarget? platformTarget;
  final ProjectedMotionPolicy motion;
  final PlatformProjectionAdapter? platformAdapter;

  const _PackVariantKey({
    required this.packId,
    required this.slot,
    required this.platformTarget,
    required this.motion,
    required this.platformAdapter,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is _PackVariantKey &&
        other.packId == packId &&
        other.slot == slot &&
        other.platformTarget == platformTarget &&
        other.motion == motion &&
        other.platformAdapter == platformAdapter;
  }

  @override
  int get hashCode =>
      Object.hash(packId, slot, platformTarget, motion, platformAdapter);
}
