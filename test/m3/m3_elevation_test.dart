import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/src/m3/m3_elevation.dart';

void main() {
  group('toBoxShadows', () {
    const shadowColor = Color(0xFF000000);

    test('returns empty list for 0 elevation', () {
      final shadows = toBoxShadows(0, shadowColor);
      expect(shadows, isEmpty);
    });

    test('returns empty list for negative elevation', () {
      final shadows = toBoxShadows(-5.0, shadowColor);
      expect(shadows, isEmpty);
    });

    test('returns correct box shadows for positive elevation', () {
      const elevation = 4.0;
      final shadows = toBoxShadows(elevation, shadowColor);

      expect(shadows, hasLength(3));

      // 1st shadow
      expect(shadows[0].color, shadowColor.withAlpha((255 * 0.2).round()));
      expect(shadows[0].offset, const Offset(0, elevation));
      expect(shadows[0].blurRadius, elevation * 2);
      expect(shadows[0].spreadRadius, 0);

      // 2nd shadow
      expect(shadows[1].color, shadowColor.withAlpha((255 * 0.12).round()));
      expect(shadows[1].offset, const Offset(0, elevation * 0.5));
      expect(shadows[1].blurRadius, elevation);
      expect(shadows[1].spreadRadius, 0);

      // 3rd shadow
      expect(shadows[2].color, shadowColor.withAlpha((255 * 0.14).round()));
      expect(shadows[2].offset, const Offset(0, elevation * 1.5));
      expect(shadows[2].blurRadius, elevation * 1.5);
      expect(shadows[2].spreadRadius, 0);
    });
  });
}
