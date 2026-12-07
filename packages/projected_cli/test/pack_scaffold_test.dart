import 'package:projected_cli/projected_cli.dart';
import 'package:test/test.dart';

void main() {
  group('PackScaffoldEmitter', () {
    test(
      'emits four formatted files with typed tokens, projectors, and pack definition',
      () {
        final PackScaffoldFiles scaffold = PackScaffoldEmitter().emit(
          'arcade_ops',
        );

        expect(scaffold.packName, 'arcade_ops');
        expect(scaffold.classPrefix, 'ArcadeOps');
        expect(scaffold.variablePrefix, 'arcadeOps');
        expect(scaffold.files.keys, <String>[
          'arcade_ops_tokens.dart',
          'arcade_ops_projectors.dart',
          'arcade_ops_theme_pack.dart',
          'arcade_ops.dart',
        ]);

        final String tokensSource = scaffold.files['arcade_ops_tokens.dart']!;
        expect(tokensSource, contains('class ArcadeOpsTokens'));
        expect(tokensSource, contains('ArcadeOpsTokens copyWith('));
        expect(tokensSource, contains('int get hashCode'));

        final String projectorsSource =
            scaffold.files['arcade_ops_projectors.dart']!;
        expect(projectorsSource, contains('arcadeOpsBannerSlot'));
        expect(projectorsSource, contains('projectArcadeOpsButtonPrimary'));
        expect(projectorsSource, contains('projectArcadeOpsBadge'));
        expect(
          projectorsSource,
          contains('projectArcadeOpsSwitchTrackSelected'),
        );

        final String packSource = scaffold.files['arcade_ops_theme_pack.dart']!;
        expect(
          packSource,
          contains(
            'TypedProjectedThemePack<ArcadeOpsTokens> arcadeOpsThemePack(',
          ),
        );
        expect(
          packSource,
          contains('ProjectedThemePack.define<ArcadeOpsTokens>('),
        );
        expect(packSource, contains('ProjectedSlots.buttonPrimary'));
        expect(packSource, contains('ProjectedSlots.textField'));
        expect(packSource, contains('ProjectedParts.panelFrame'));

        final String barrelSource = scaffold.files['arcade_ops.dart']!;
        expect(barrelSource, contains("export 'arcade_ops_tokens.dart';"));
        expect(barrelSource, contains("export 'arcade_ops_projectors.dart';"));
        expect(barrelSource, contains("export 'arcade_ops_theme_pack.dart';"));
      },
    );

    test('rejects invalid pack identifiers', () {
      for (final String bad in const <String>[
        'BadName',
        '123pack',
        'bad-name',
        '../escape',
      ]) {
        expect(() => PackScaffoldEmitter().emit(bad), throwsArgumentError);
      }
    });
  });
}
