import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_cupertino/projected_cupertino.dart';

void main() {
  test(
    'projectCupertinoButton applies correct projection logic based on phase',
    () {
      const tokens = CupertinoTokens(
        primary: Color(0xFF007AFF),
        onPrimary: Color(0xFFFFFFFF),
        background: Color(0xFF000000),
        onBackground: Color(0xFFFFFFFF),
      );

      final idleProj = projectCupertinoButton(tokens, InteractionPhase.idle);
      expect(
        (idleProj.decoration as BoxDecoration).color,
        equals(const Color(0xFF007AFF)),
      );
      expect(idleProj.contentColor, equals(const Color(0xFFFFFFFF)));

      final pressedProj = projectCupertinoButton(
        tokens,
        InteractionPhase.pressed,
      );
      expect(
        (pressedProj.decoration as BoxDecoration).color,
        equals(const Color(0xFF007AFF).withAlpha((255 * 0.78).round())),
      );
      expect(
        pressedProj.contentColor,
        equals(const Color(0xFFFFFFFF).withAlpha((255 * 0.85).round())),
      );

      final disabledProj = projectCupertinoButton(
        tokens,
        InteractionPhase.disabled,
      );
      expect(
        (disabledProj.decoration as BoxDecoration).color,
        equals(const Color(0xFFFFFFFF).withAlpha((255 * 0.12).round())),
      );
      expect(
        disabledProj.contentColor,
        equals(const Color(0xFFFFFFFF).withAlpha((255 * 0.38).round())),
      );
    },
  );

  test(
    'projectCupertinoTintedButton uses translucent primary fill and primary label',
    () {
      const tokens = CupertinoTokens(
        primary: Color(0xFF007AFF),
        onPrimary: Color(0xFFFFFFFF),
        background: Color(0xFFFFFFFF),
        onBackground: Color(0xFF000000),
      );

      final idleProj = projectCupertinoTintedButton(
        tokens,
        InteractionPhase.idle,
      );
      expect(
        (idleProj.decoration as BoxDecoration).color,
        equals(const Color(0xFF007AFF).withAlpha((255 * 0.15).round())),
      );
      expect(idleProj.contentColor, equals(const Color(0xFF007AFF)));

      final disabledProj = projectCupertinoTintedButton(
        tokens,
        InteractionPhase.disabled,
      );
      expect(
        (disabledProj.decoration as BoxDecoration).color,
        equals(const Color(0xFF000000).withAlpha((255 * 0.08).round())),
      );
      expect(
        disabledProj.contentColor,
        equals(const Color(0xFF000000).withAlpha((255 * 0.38).round())),
      );
    },
  );
}
