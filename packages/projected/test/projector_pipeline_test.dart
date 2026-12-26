import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

void main() {
  test('Projector pipeline withRadius test', () {
    SurfaceProjection baseProjector(int tokens, InteractionPhase state) {
      return SurfaceProjection(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      );
    }

    final Projector<int, InteractionPhase> newProjector = baseProjector
        .withRadius(8);
    final SurfaceProjection projection = newProjector(1, InteractionPhase.idle);

    final BoxDecoration dec = projection.decoration as BoxDecoration;
    expect(dec.borderRadius, BorderRadius.circular(8));
  });

  test('Projector pipeline withScale test', () {
    SurfaceProjection baseProjector(int tokens, InteractionPhase state) {
      return const SurfaceProjection();
    }

    final Projector<int, InteractionPhase> newProjector = baseProjector
        .withScale(0.9);

    final SurfaceProjection idleProjection = newProjector(
      1,
      InteractionPhase.idle,
    );
    expect(idleProjection.scale, 1.0);

    final SurfaceProjection pressedProjection = newProjector(
      1,
      InteractionPhase.pressed,
    );
    expect(pressedProjection.scale, 0.9);
  });

  group('Projector pipeline forPlatform', () {
    test('adapts EdgeInsets across touch, precisionMouse, and gamepad', () {
      SurfaceProjection baseProjector(int tokens, InteractionPhase state) {
        return const SurfaceProjection(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        );
      }

      const PlatformTarget touch = AndroidTarget(
        input: InputModality.touch,
        windowClass: WindowClass.compact,
        textScaleFactor: 1.0,
      );
      const PlatformTarget mouse = LinuxTarget(
        input: InputModality.precisionMouse,
        windowClass: WindowClass.expanded,
        textScaleFactor: 1.0,
      );
      const PlatformTarget gamepad = WebTarget(
        input: InputModality.gamepadOrRemote,
        windowClass: WindowClass.expanded,
        textScaleFactor: 1.0,
      );

      expect(
        baseProjector.forPlatform(touch)(1, InteractionPhase.idle).padding,
        const EdgeInsets.fromLTRB(20.0, 12.5, 20.0, 12.5),
      );
      expect(
        baseProjector.forPlatform(mouse)(1, InteractionPhase.idle).padding,
        const EdgeInsets.fromLTRB(17.0, 8.0, 17.0, 8.0),
      );
      expect(
        baseProjector.forPlatform(gamepad)(1, InteractionPhase.idle).padding,
        const EdgeInsets.fromLTRB(24.0, 13.0, 24.0, 13.0),
      );
    });

    test('scales EdgeInsetsDirectional, honors explicit overrides, and preserves null padding', () {
      SurfaceProjection directionalProjector(
        int tokens,
        InteractionPhase state,
      ) {
        return const SurfaceProjection(
          padding: EdgeInsetsDirectional.fromSTEB(20, 10, 16, 12),
        );
      }

      SurfaceProjection nullPaddingProjector(
        int tokens,
        InteractionPhase state,
      ) {
        return const SurfaceProjection();
      }

      const PlatformTarget mouse = WindowsTarget(
        input: InputModality.precisionMouse,
        windowClass: WindowClass.medium,
        textScaleFactor: 1.0,
      );
      const PlatformTarget touch = AppleTarget(
        input: InputModality.touch,
        windowClass: WindowClass.compact,
        textScaleFactor: 1.0,
      );

      expect(
        directionalProjector
            .forPlatform(mouse)(1, InteractionPhase.idle)
            .padding,
        isA<EdgeInsetsDirectional>()
            .having(
              (EdgeInsetsDirectional e) => e.start,
              'start',
              closeTo(17.0, 1e-6),
            )
            .having(
              (EdgeInsetsDirectional e) => e.top,
              'top',
              closeTo(8.0, 1e-6),
            )
            .having(
              (EdgeInsetsDirectional e) => e.end,
              'end',
              closeTo(13.6, 1e-6),
            )
            .having(
              (EdgeInsetsDirectional e) => e.bottom,
              'bottom',
              closeTo(9.6, 1e-6),
            ),
      );

      const EdgeInsets customTouchPadding = EdgeInsets.all(32);
      expect(
        directionalProjector
            .forPlatform(
              touch,
              config: const PlatformPaddingConfig(
                touchPadding: customTouchPadding,
              ),
            )(1, InteractionPhase.idle)
            .padding,
        customTouchPadding,
      );

      expect(
        nullPaddingProjector
            .forPlatform(touch)(1, InteractionPhase.idle)
            .padding,
        isNull,
      );
    });
  });

  group('ComposedProjector and ShapeDecoration modifiers', () {
    test('retains O(1) cache hits across equal ComposedProjector rebuilds', () {
      SurfaceProjection base(int tokens, InteractionPhase state) {
        return const SurfaceProjection(
          decoration: BoxDecoration(color: Color(0xFF224466)),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        );
      }

      final ProjectionMatrixCache cache = ProjectionMatrixCache();
      final ComposedProjector<int, InteractionPhase> first = base.compose(
        const <ProjectorModifier>[
          RadiusModifier(12),
          PressedScaleModifier(0.95),
        ],
      );
      final ComposedProjector<int, InteractionPhase> second = base.compose(
        const <ProjectorModifier>[
          RadiusModifier(12),
          PressedScaleModifier(0.95),
        ],
      );

      expect(first, equals(second));
      expect(first.hashCode, equals(second.hashCode));

      final CachedProjectionMatrix<int, InteractionPhase> m1 = first
          .resolveMatrix(
            tokens: 1,
            states: InteractionPhase.values,
            cache: cache,
          );
      final CachedProjectionMatrix<int, InteractionPhase> m2 = second
          .resolveMatrix(
            tokens: 1,
            states: InteractionPhase.values,
            cache: cache,
          );

      expect(identical(m1, m2), isTrue);
      expect(cache.misses, 1);
      expect(cache.hits, 1);
      expect(m2.project(1, InteractionPhase.pressed).scale, 0.95);
    });

    test('applies withRadius and asDanger to ShapeDecoration', () {
      SurfaceProjection shapeBase(int tokens, InteractionPhase state) {
        return ShapeDecoration(
          color: const Color(0xFF112233),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
            side: const BorderSide(color: Color(0xFF445566)),
          ),
        ).letProjection();
      }

      final SurfaceProjection rounded = shapeBase.withRadius(14)(
        1,
        InteractionPhase.idle,
      );
      final ShapeDecoration roundedDec = rounded.decoration as ShapeDecoration;
      expect(
        (roundedDec.shape as RoundedRectangleBorder).borderRadius,
        BorderRadius.circular(14),
      );

      final SurfaceProjection danger = shapeBase.asDanger(
        customDangerColor: const Color(0xFFCC0000),
      )(1, InteractionPhase.idle);
      final ShapeDecoration dangerDec = danger.decoration as ShapeDecoration;
      expect(dangerDec.color, const Color(0xFFCC0000));
      expect(danger.contentColor, const Color(0xFFFFFFFF));
    });
  });
}

extension on Decoration {
  SurfaceProjection letProjection() => SurfaceProjection(decoration: this);
}
