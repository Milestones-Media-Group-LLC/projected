import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/src/core/state/standard_interaction_phase.dart';
import 'package:projected/src/core/projections/surface_projection.dart';
import 'package:projected/src/core/extensions/projector_pipeline.dart';

void main() {
  test('Projector pipeline withRadius test', () {
    SurfaceProjection baseProjector(int tokens, InteractionPhase state) {
      return SurfaceProjection(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
        ),
      );
    }

    final newProjector = baseProjector.withRadius(8);
    final projection = newProjector(1, InteractionPhase.idle);

    final dec = projection.decoration as BoxDecoration;
    expect(dec.borderRadius, BorderRadius.circular(8));
  });

  test('Projector pipeline withScale test', () {
    SurfaceProjection baseProjector(int tokens, InteractionPhase state) {
      return const SurfaceProjection();
    }

    final newProjector = baseProjector.withScale(0.9);

    final idleProjection = newProjector(1, InteractionPhase.idle);
    expect(idleProjection.scale, 1.0);

    final pressedProjection = newProjector(1, InteractionPhase.pressed);
    expect(pressedProjection.scale, 0.9);
  });
}
