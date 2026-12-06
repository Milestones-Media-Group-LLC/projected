import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected_chronos/projected_chronos.dart';

void main() {
  group('ChronosTokens Tests', () {
    test(
      'ChronosTheme enum correctly resolves to corresponding ChronosTokens presets',
      () {
        expect(ChronosTheme.lcars.tokens.name, equals('LCARS Federation'));
        expect(
          ChronosTheme.lcars.tokens.background,
          equals(const Color(0xFF000000)),
        );

        expect(ChronosTheme.tokyoNight.tokens.name, equals('Tokyo Night'));
        expect(
          ChronosTheme.tokyoNight.tokens.background,
          equals(const Color(0xFF1A1B26)),
        );

        expect(ChronosTheme.catppuccin.tokens.name, equals('Catppuccin Mocha'));
        expect(
          ChronosTheme.catppuccin.tokens.background,
          equals(const Color(0xFF1E1E2E)),
        );

        expect(ChronosTheme.solarized.tokens.name, equals('Solarized Dark'));
        expect(
          ChronosTheme.solarized.tokens.background,
          equals(const Color(0xFF002B36)),
        );

        expect(ChronosTheme.phosphor84.tokens.name, equals('Phosphor 84'));
        expect(
          ChronosTheme.phosphor84.tokens.background,
          equals(const Color(0xFF080D08)),
        );
      },
    );
  });
}
