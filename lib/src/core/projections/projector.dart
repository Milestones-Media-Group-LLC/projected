import '../contracts/projected_state_interface.dart';
import 'surface_projection.dart';

/// A pure function transforming tokens and any valid state interface into a projection.
typedef Projector<TTokens, TState extends ProjectedStateInterface> =
    SurfaceProjection Function(
  TTokens tokens,
  TState state,
);
