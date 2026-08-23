import '../state/interaction_phase.dart';

typedef Projector<TTokens, TProjection> = TProjection Function(
  TTokens tokens,
  InteractionPhase phase,
);
