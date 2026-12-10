import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_m3/projected_m3.dart';

void main() {
  test('M3ProjectionMatrix precomputes and caches projections', () {
    const tokens = M3ColorScheme(
      primary: Color(0xFF000000),
      onPrimary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFF111111),
      onSecondaryContainer: Color(0xFF222222),
      surface: Color(0xFF333333),
      onSurface: Color(0xFF444444),
      outline: Color(0xFF555555),
    );

    int computeCount = 0;

    SurfaceProjection customProjector(M3ColorScheme t, InteractionPhase phase) {
      computeCount++;
      return SurfaceProjection(
        decoration: BoxDecoration(color: t.primary),
        contentColor: t.onPrimary,
        padding: EdgeInsets.zero,
        textStyle: const TextStyle(),
      );
    }

    final matrix = M3ProjectionMatrix.compute(tokens, customProjector);

    // Should have computed 5 times (one for each phase)
    expect(computeCount, equals(5));

    // Accessing shouldn't compute again
    final proj = matrix.project(tokens, InteractionPhase.idle);
    expect(proj.contentColor, equals(const Color(0xFFFFFFFF)));
    expect(computeCount, equals(5));

    // Repeated compute with the same tokens and projector hits the memo cache
    final cachedMatrix = M3ProjectionMatrix.compute(tokens, customProjector);
    expect(identical(cachedMatrix, matrix), isTrue);
    expect(computeCount, equals(5));
  });
}
