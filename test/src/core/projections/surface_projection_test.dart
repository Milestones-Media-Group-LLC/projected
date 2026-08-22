import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/src/core/projections/surface_projection.dart';

void main() {
  group('SurfaceProjection', () {
    test('uses default values when no arguments provided', () {
      const projection = SurfaceProjection();

      expect(projection.decoration, const BoxDecoration());
      expect(projection.textStyle, isNull);
      expect(projection.contentColor, isNull);
      expect(projection.padding, isNull);
      expect(projection.scale, 1.0);
      expect(projection.duration, const Duration(milliseconds: 200));
      expect(projection.curve, Curves.easeInOutCubic);
    });

    test('assigns properties correctly', () {
      const decoration = BoxDecoration(color: Color(0xFF000000));
      const textStyle = TextStyle(fontSize: 16);
      const contentColor = Color(0xFFFFFFFF);
      const padding = EdgeInsets.all(8.0);
      const scale = 0.95;
      const duration = Duration(milliseconds: 300);
      const curve = Curves.easeIn;

      const projection = SurfaceProjection(
        decoration: decoration,
        textStyle: textStyle,
        contentColor: contentColor,
        padding: padding,
        scale: scale,
        duration: duration,
        curve: curve,
      );

      expect(projection.decoration, decoration);
      expect(projection.textStyle, textStyle);
      expect(projection.contentColor, contentColor);
      expect(projection.padding, padding);
      expect(projection.scale, scale);
      expect(projection.duration, duration);
      expect(projection.curve, curve);
    });

    test('supports value equality', () {
      const projection1 = SurfaceProjection(
        decoration: BoxDecoration(color: Color(0xFF000000)),
        scale: 0.95,
      );

      const projection2 = SurfaceProjection(
        decoration: BoxDecoration(color: Color(0xFF000000)),
        scale: 0.95,
      );

      const projection3 = SurfaceProjection(
        decoration: BoxDecoration(color: Color(0xFFFFFFFF)),
        scale: 1.0,
      );

      expect(projection1, equals(projection2));
      expect(projection1, isNot(equals(projection3)));
    });

    test('generates correct hashCode', () {
      const projection1 = SurfaceProjection(
        decoration: BoxDecoration(color: Color(0xFF000000)),
        scale: 0.95,
      );

      const projection2 = SurfaceProjection(
        decoration: BoxDecoration(color: Color(0xFF000000)),
        scale: 0.95,
      );

      const projection3 = SurfaceProjection(
        decoration: BoxDecoration(color: Color(0xFFFFFFFF)),
        scale: 1.0,
      );

      expect(projection1.hashCode, equals(projection2.hashCode));
      expect(projection1.hashCode, isNot(equals(projection3.hashCode)));
    });
  });
}
