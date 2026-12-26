import 'package:flutter/foundation.dart' show mapEquals;
import 'package:flutter/widgets.dart';

import '../cache/cached_projection_matrix.dart';
import '../contracts/projected_state_interface.dart';
import '../platform/platform_target.dart';
import '../projections/projector.dart';
import '../projections/surface_projection.dart';
import 'projected_pack_policy.dart';
import 'projected_slot.dart';

part 'projected_theme_pack_entries.dart';

/// Builder callback producing custom widget chrome for a [ProjectedPartSlot].
typedef ProjectedPartBuilder<TTokens, TData> = Widget Function(
  BuildContext context,
  TTokens tokens,
  TData data,
);

/// Mutable builder registry used inside [ProjectedThemePack.define] to bind slots.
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

/// Mutable builder registry used inside [ProjectedThemePack.define] to bind custom parts.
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
/// Cached, type-safe resolver for a single [ProjectedSlot] within a [ProjectedThemePack].
class ProjectedSlotResolver<TState extends ProjectedStateInterface> {
  final SurfaceProjection Function(TState state) _project;

  const ProjectedSlotResolver._(this._project);

  SurfaceProjection call(TState state) => _project(state);

  SurfaceProjection project(TState state) => _project(state);
}

@immutable
/// Runtime-swappable visual grammar bundling tokens, slot projectors, parts, motion, and platform adaptation.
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
    void Function(ProjectedSlotRegistry<TTokens> slots)? registerSlots,
    void Function(ProjectedPartRegistry<TTokens> parts)? registerParts,
    ProjectedPackOptions options = const ProjectedPackOptions(),
  }) {
    final ProjectedSlotRegistry<TTokens> slotRegistry =
        ProjectedSlotRegistry<TTokens>._();
    registerSlots?.call(slotRegistry);

    final ProjectedPartRegistry<TTokens> partRegistry =
        ProjectedPartRegistry<TTokens>._();
    registerParts?.call(partRegistry);

    final Iterable<ProjectedPackExtension> extensions =
        options.extensions ?? const <ProjectedPackExtension>[];
    final Map<Type, ProjectedPackExtension> extMap =
        <Type, ProjectedPackExtension>{
          for (final ProjectedPackExtension ext in extensions)
            ext.runtimeType: ext,
        };

    return TypedProjectedThemePack<TTokens>._(
      id: id,
      displayName: options.displayName ?? id,
      tokens: tokens,
      motion: options.motion ?? const ProjectedMotionPolicy(),
      platformAdapter: options.clearPlatformAdapter
          ? null
          : (options.platformAdapter ?? ProjectedPlatformAdapters.standard),
      fallback: options.fallback as ProjectedThemePack?,
      slots: slotRegistry._build(),
      parts: partRegistry._build(),
      extensions: Map<Type, ProjectedPackExtension>.unmodifiable(extMap),
    );
  }
}

@immutable
/// Concrete [ProjectedThemePack] parameterized by its strongly typed [TTokens] model.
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
    required this._slots,
    required this._parts,
    required this._extensions,
  });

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
        tokens,
        _SlotResolveRequest<TState>(
          packId: id,
          motion: motion,
          platformAdapter: platformAdapter,
          platformTarget: platformTarget,
          states: states,
          cache: cache,
        ),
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
    TTokens? tokens,
    void Function(ProjectedSlotRegistry<TTokens> slots)? registerSlots,
    void Function(ProjectedPartRegistry<TTokens> parts)? registerParts,
    ProjectedPackOptions options = const ProjectedPackOptions(),
  }) {
    final ProjectedSlotRegistry<TTokens> slotRegistry =
        ProjectedSlotRegistry<TTokens>._(_slots);
    registerSlots?.call(slotRegistry);

    final ProjectedPartRegistry<TTokens> partRegistry =
        ProjectedPartRegistry<TTokens>._(_parts);
    registerParts?.call(partRegistry);

    final Map<Type, ProjectedPackExtension> nextExtensions =
        <Type, ProjectedPackExtension>{..._extensions};
    if (options.extensions != null) {
      for (final ProjectedPackExtension ext in options.extensions!) {
        nextExtensions[ext.runtimeType] = ext;
      }
    }

    return TypedProjectedThemePack<TTokens>._(
      id: id ?? this.id,
      displayName: options.displayName ?? displayName,
      tokens: tokens ?? this.tokens,
      motion: options.motion ?? motion,
      platformAdapter: options.clearPlatformAdapter
          ? null
          : (options.platformAdapter ?? platformAdapter),
      fallback: options.clearFallback
          ? null
          : ((options.fallback as ProjectedThemePack?) ?? fallback),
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
