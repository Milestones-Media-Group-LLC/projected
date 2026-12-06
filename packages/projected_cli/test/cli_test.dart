import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

void main() {
  late Directory snapshotDir;
  late String dillPath;
  late Directory tempDir;

  setUpAll(() {
    snapshotDir = Directory.systemTemp.createTempSync('projected_cli_dill_');
    dillPath = p.join(snapshotDir.path, 'projected.dill');
    final cliSource = p.normalize(
      p.join(Directory.current.path, 'bin/projected.dart'),
    );
    final compile = Process.runSync('dart', [
      'compile',
      'kernel',
      cliSource,
      '-o',
      dillPath,
    ]);
    if (compile.exitCode != 0) {
      fail('Failed to compile CLI kernel: ${compile.stderr}');
    }
  });

  tearDownAll(() {
    if (snapshotDir.existsSync()) {
      snapshotDir.deleteSync(recursive: true);
    }
  });

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('projected_cli_test_');
  });

  tearDown(() {
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  ProcessResult runCli(List<String> args) {
    return Process.runSync('dart', [
      dillPath,
      ...args,
    ], workingDirectory: tempDir.path);
  }

  group('init command', () {
    test('scaffolds projected.yaml in working directory', () {
      final result = runCli(['init']);
      expect(result.exitCode, equals(0));
      expect(result.stdout, contains('Created projected.yaml'));

      final file = File(p.join(tempDir.path, 'projected.yaml'));
      expect(file.existsSync(), isTrue);
    });

    test('reports when projected.yaml already exists', () {
      File(
        p.join(tempDir.path, 'projected.yaml'),
      ).writeAsStringSync('existing');
      final result = runCli(['init']);
      expect(result.exitCode, equals(0));
      expect(result.stdout, contains('projected.yaml already exists.'));
    });
  });

  group('add command', () {
    test('ejects valid component template', () {
      final result = runCli(['add', 'button', '-o', 'test_out']);
      expect(result.exitCode, equals(0));
      expect(result.stdout, contains('Component button added at'));

      final file = File(p.join(tempDir.path, 'test_out', 'button.dart'));
      expect(file.existsSync(), isTrue);
      expect(file.readAsStringSync(), contains('// Ejected button template'));
    });

    test(
      'rejects path traversal and invalid component names with exit code 64',
      () {
        for (final badName in ['../escape', 'foo/bar', r'foo\bar', 'BadName']) {
          final result = runCli(['add', badName, '-o', 'test_out']);
          expect(
            result.exitCode,
            equals(64),
            reason: 'Expected exit 64 for $badName',
          );
          expect(result.stderr, contains('Invalid component name'));
        }
        expect(
          Directory(p.join(tempDir.path, 'test_out')).existsSync(),
          isFalse,
        );
        expect(File(p.join(tempDir.path, 'escape.dart')).existsSync(), isFalse);
      },
    );

    test('fails with exit code 64 when component argument is omitted', () {
      final result = runCli(['add']);
      expect(result.exitCode, equals(64));
      expect(result.stderr, contains('Please specify a component to add'));
    });
  });

  group('import command', () {
    test('generates app_tokens.g.dart from W3C tokens JSON', () {
      final tokensFile = File(p.join(tempDir.path, 'tokens.json'));
      tokensFile.writeAsStringSync('''
{
  "color": {
    "primary": { "\$value": "#0055FF", "\$type": "color" }
  },
  "spacing": {
    "small": { "\$value": "8px", "\$type": "dimension" }
  }
}
''');

      final result = runCli(['import', 'tokens.json', '-o', 'lib/tokens']);
      expect(result.exitCode, equals(0));
      expect(
        result.stdout,
        contains(
          'Tokens generated at: ${p.join('lib/tokens', 'app_tokens.g.dart')}',
        ),
      );

      final outFile = File(
        p.join(tempDir.path, 'lib/tokens/app_tokens.g.dart'),
      );
      expect(outFile.existsSync(), isTrue);
      final generated = outFile.readAsStringSync();
      expect(generated, contains('Color(0xFF0055FF)'));
      expect(generated, contains('spacing_small = 8'));
    });

    test(
      'fails with exit code 66 and interpolated path when file is missing',
      () {
        final result = runCli(['import', 'missing.json']);
        expect(result.exitCode, equals(66));
        expect(result.stderr, contains('File not found: missing.json'));
      },
    );
  });
}
