part of 'projected_theme_pack.dart';

@immutable
class _SlotResolveRequest<TReq extends ProjectedStateInterface> {
  final String packId;
  final ProjectedMotionPolicy motion;
  final PlatformProjectionAdapter? platformAdapter;
  final PlatformTarget? platformTarget;
  final Iterable<TReq>? states;
  final ProjectionMatrixCache? cache;

  const _SlotResolveRequest({
    required this.packId,
    required this.motion,
    required this.platformAdapter,
    required this.platformTarget,
    required this.states,
    required this.cache,
  });
}

@immutable
abstract class _SlotEntry<TTokens> {
  const _SlotEntry();

  ProjectedSlotResolver<TReq> resolve<TReq extends ProjectedStateInterface>(
    TTokens tokens,
    _SlotResolveRequest<TReq> request,
  );
}

@immutable
class _TypedSlotEntry<TTokens, TState extends ProjectedStateInterface>
    extends _SlotEntry<TTokens> {
  final ProjectedSlot<TState> slot;
  final Projector<TTokens, TState> projector;

  const _TypedSlotEntry({required this.slot, required this.projector});

  @override
  ProjectedSlotResolver<TReq> resolve<TReq extends ProjectedStateInterface>(
    TTokens tokens,
    _SlotResolveRequest<TReq> request,
  ) {
    final Iterable<TState> effectiveStates = request.states != null
        ? request.states!.whereType<TState>()
        : (slot.defaultStates ?? const <Never>[]);

    final _PackVariantKey variantKey = _PackVariantKey(
      packId: request.packId,
      slot: slot,
      platformTarget: request.platformTarget,
      motion: request.motion,
      platformAdapter: request.platformAdapter,
    );

    final CachedProjectionMatrix<TTokens, TState> matrix =
        CachedProjectionMatrix.resolve<TTokens, TState>(
          tokens: tokens,
          projector: projector,
          states: effectiveStates,
          variantKey: variantKey,
          cache: request.cache,
          projectorBuilder: () => (TTokens activeTokens, TState activeState) {
            SurfaceProjection projection = projector(activeTokens, activeState);
            projection = request.motion.applyTo(projection);
            if (request.platformTarget != null &&
                request.platformAdapter != null) {
              projection = request.platformAdapter!(
                projection,
                request.platformTarget!,
                slot,
              );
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
