import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/src/adapters/material/m3_adapter.dart';
import 'package:projected/src/core/state/standard_interaction_phase.dart';
import 'package:projected/src/m3/m3_button_projectors.dart';

void main() {
  test('M3ProjectionMatrix O(1) caching', () {
    final scheme = const ColorScheme.light().toM3Tokens();
    final matrix = M3ProjectionMatrix.compute(scheme, projectM3Filled);

    // Test cache lookup works for all phases
    for (final phase in InteractionPhase.values) {
      final projection = matrix.project(scheme, phase);
      final raw = projectM3Filled(scheme, phase);
      expect(projection, equals(raw));
    }
  });
}
