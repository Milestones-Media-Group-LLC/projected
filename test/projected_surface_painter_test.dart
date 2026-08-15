import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/src/core/primitives/projected_surface_painter.dart';
import 'package:projected/src/core/projections/surface_projection.dart';

class FakeCanvas extends Fake implements Canvas {
  final List<Path> paths = [];
  final List<Paint> paints = [];

  @override
  void drawPath(Path path, Paint paint) {
    paths.add(path);
    paints.add(paint);
  }
}

void main() {
  group('ProjectedSurfacePainter', () {
    test('does nothing if decoration is null', () {
      final canvas = FakeCanvas();
      final painter = ProjectedSurfacePainter(const SurfaceProjection());

      painter.paint(canvas, const Size(100, 100));

      expect(canvas.paths, isEmpty);
      expect(canvas.paints, isEmpty);
    });

    test('draws background color with BorderRadius', () {
      final canvas = FakeCanvas();
      const decoration = BoxDecoration(
        color: Color(0xFFFF0000),
        borderRadius: BorderRadius.all(Radius.circular(8)),
      );
      final painter = ProjectedSurfacePainter(
        const SurfaceProjection(decoration: decoration),
      );

      painter.paint(canvas, const Size(100, 100));

      expect(canvas.paths.length, 1);
      expect(canvas.paints.length, 1);

      final paint = canvas.paints.first;
      expect(paint.color, const Color(0xFFFF0000));
      expect(paint.style, PaintingStyle.fill);
    });

    test('draws shadows with BorderRadius', () {
      final canvas = FakeCanvas();
      const shadow = BoxShadow(
        color: Color(0xFF00FF00),
        offset: Offset(2, 2),
        blurRadius: 4,
        spreadRadius: 1,
      );
      const decoration = BoxDecoration(
        color: Color(0xFFFFFFFF),
        boxShadow: [shadow],
        borderRadius: BorderRadius.all(Radius.circular(8)),
      );
      final painter = ProjectedSurfacePainter(
        const SurfaceProjection(decoration: decoration),
      );

      painter.paint(canvas, const Size(100, 100));

      // Should draw shadow then background
      expect(canvas.paths.length, 2);
      expect(canvas.paints.length, 2);

      final shadowPaint = canvas.paints.first;
      expect(shadowPaint.color, const Color(0xFF00FF00));
      // maskFilter is harder to test directly via Paint fields, but we know it's a shadow
      // the second paint is the fill
      final fillPaint = canvas.paints.last;
      expect(fillPaint.color, const Color(0xFFFFFFFF));
    });

    test('draws background color', () {
      final canvas = FakeCanvas();
      const decoration = BoxDecoration(color: Color(0xFFFF0000));
      final painter = ProjectedSurfacePainter(
        const SurfaceProjection(decoration: decoration),
      );

      painter.paint(canvas, const Size(100, 100));

      expect(canvas.paths.length, 1);
      expect(canvas.paints.length, 1);

      final paint = canvas.paints.first;
      expect(paint.color, const Color(0xFFFF0000));
      expect(paint.style, PaintingStyle.fill);
    });

    test('draws shadows', () {
      final canvas = FakeCanvas();
      const shadow = BoxShadow(
        color: Color(0xFF00FF00),
        offset: Offset(2, 2),
        blurRadius: 4,
        spreadRadius: 1,
      );
      const decoration = BoxDecoration(
        color: Color(0xFFFFFFFF),
        boxShadow: [shadow],
      );
      final painter = ProjectedSurfacePainter(
        const SurfaceProjection(decoration: decoration),
      );

      painter.paint(canvas, const Size(100, 100));

      // Should draw shadow then background
      expect(canvas.paths.length, 2);
      expect(canvas.paints.length, 2);

      final shadowPaint = canvas.paints.first;
      expect(shadowPaint.color, const Color(0xFF00FF00));
      // maskFilter is harder to test directly via Paint fields, but we know it's a shadow
      // the second paint is the fill
      final fillPaint = canvas.paints.last;
      expect(fillPaint.color, const Color(0xFFFFFFFF));
    });

    test('draws borders', () {
      final canvas = FakeCanvas();
      final border = Border.all(color: const Color(0xFF0000FF), width: 2.0);
      final decoration = BoxDecoration(
        border: border,
      );
      final painter = ProjectedSurfacePainter(
        SurfaceProjection(decoration: decoration),
      );

      painter.paint(canvas, const Size(100, 100));

      expect(canvas.paths.length, 1);
      expect(canvas.paints.length, 1);

      final paint = canvas.paints.first;
      expect(paint.color, const Color(0xFF0000FF));
      expect(paint.strokeWidth, 2.0);
      expect(paint.style, PaintingStyle.stroke);
    });

    test('shouldRepaint returns true for different projection', () {
      final painter1 = ProjectedSurfacePainter(
        const SurfaceProjection(decoration: BoxDecoration(color: Color(0xFFFF0000))),
      );
      final painter2 = ProjectedSurfacePainter(
        const SurfaceProjection(decoration: BoxDecoration(color: Color(0xFF00FF00))),
      );

      expect(painter2.shouldRepaint(painter1), isTrue);
    });

    test('shouldRepaint returns false for same projection', () {
      const projection = SurfaceProjection(decoration: BoxDecoration(color: Color(0xFFFF0000)));
      final painter1 = ProjectedSurfacePainter(projection);
      final painter2 = ProjectedSurfacePainter(projection);

      expect(painter2.shouldRepaint(painter1), isFalse);
    });
  });
}
