import '../projections/surface_projection.dart';
import 'projected_state_interface.dart';

/// Contract mapping `(TTokens, TState)` pairs to deterministic [SurfaceProjection] values.
abstract interface class ProjectionMatrix<
  TTokens,
  TState extends ProjectedStateInterface
> {
  SurfaceProjection project(TTokens tokens, TState state);
}
