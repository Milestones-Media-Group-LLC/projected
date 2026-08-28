import '../contracts/projected_state_interface.dart';
import 'surface_projection.dart';
import 'text_projection.dart';

/// A pure function transforming tokens and any valid state interface into a projection.
typedef Projector<TTokens, TState extends ProjectedStateInterface>
    = SurfaceProjection Function(
  TTokens tokens,
  TState state,
);

/// A pure function transforming tokens and any valid state interface into a text projection.
typedef TextProjector<TTokens, TState extends ProjectedStateInterface>
    = TextProjection Function(
  TTokens tokens,
  TState state,
);
