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

    test(
      'scales EdgeInsetsDirectional, honors explicit overrides, and preserves null padding',
      () {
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
              .forPlatform(touch, touchPadding: customTouchPadding)(
                1,
                InteractionPhase.idle,
              )
              .padding,
          customTouchPadding,
        );

        expect(
          nullPaddingProjector
              .forPlatform(touch)(1, InteractionPhase.idle)
              .padding,
          isNull,
        );
      },
    );
  });
}
