import 'dart:io';

import 'package:args/command_runner.dart';
import 'package:path/path.dart' as p;
import 'package:projected_cli/projected_cli.dart';

class ImportCommand extends Command<void> {
  @override
  final String name = 'import';

  @override
  final String description =
      'Compiles token JSON into typed Dart models and projection matrices.';

  ImportCommand() {
    argParser.addOption(
      'output',
      abbr: 'o',
      defaultsTo: 'lib/tokens',
      help: 'Output directory for generated tokens',
    );
  }

  @override
  void run() {
    final results = argResults!;
    if (results.rest.isEmpty) {
      stderr.writeln('Please provide a path to the tokens.json file.');
      exitCode = 64;
      return;
    }

    final inputPath = results.rest.first;
    final file = File(inputPath);
    if (!file.existsSync()) {
      stderr.writeln('File not found: $inputPath');
      exitCode = 66;
      return;
    }

    final outDir = Directory(results['output'] as String);
    if (!outDir.existsSync()) {
      outDir.createSync(recursive: true);
    }

    final jsonStr = file.readAsStringSync();
    final metadata = TokenMetadata.fromJson(jsonStr);
    final code = TokenEmitter().emit(metadata);

    final outPath = p.join(outDir.path, 'app_tokens.g.dart');
    File(outPath).writeAsStringSync(code);

    stdout.writeln('Tokens generated at: $outPath');
  }
}

class AddCommand extends Command<void> {
  static final RegExp _componentPattern = RegExp(r'^[a-z][a-z0-9_]*$');

  @override
  final String name = 'add';

  @override
  final String description =
      'Ejects headless component templates and pre-bound projectors into the local project.';

  AddCommand() {
    argParser.addOption(
      'output',
      abbr: 'o',
      defaultsTo: 'lib/ui',
      help: 'Output directory for UI components',
    );
  }

  @override
  void run() {
    final results = argResults!;
    if (results.rest.isEmpty) {
      stderr.writeln(
        'Please specify a component to add (e.g., button, card, surface).',
      );
      exitCode = 64;
      return;
    }

    final component = results.rest.first;
    if (!_componentPattern.hasMatch(component)) {
      stderr.writeln(
        'Invalid component name "$component". Expected lowercase snake_case identifier matching ^[a-z][a-z0-9_]*\$.',
      );
      exitCode = 64;
      return;
    }

    final outDir = Directory(results['output'] as String);
    if (!outDir.existsSync()) {
      outDir.createSync(recursive: true);
    }

    final outPath = p.join(outDir.path, '$component.dart');
    final canonicalOutDir = p.canonicalize(outDir.path);
    final canonicalOutPath = p.canonicalize(outPath);
    if (!p.isWithin(canonicalOutDir, canonicalOutPath)) {
      stderr.writeln(
        'Refusing to write component outside output directory: $outPath',
      );
      exitCode = 64;
      return;
    }

    File(outPath).writeAsStringSync('// Ejected $component template\n');
    stdout.writeln('Component $component added at $outPath');
  }
}

class InitCommand extends Command<void> {
  @override
  final String name = 'init';

  @override
  final String description =
      'Scaffolds a default projected.yaml configuration.';

  @override
  void run() {
    final file = File('projected.yaml');
    if (file.existsSync()) {
      stdout.writeln('projected.yaml already exists.');
      return;
    }
    file.writeAsStringSync('''
# Projected CLI Configuration
tokens: tokens.json
output: lib/tokens
''');
    stdout.writeln('Created projected.yaml');
  }
}

Future<void> main(List<String> args) async {
  final runner =
      CommandRunner<void>(
          'projected',
          'Deterministic state projections CLI tool.',
        )
        ..addCommand(ImportCommand())
        ..addCommand(AddCommand())
        ..addCommand(InitCommand());

  try {
    await runner.run(args);
  } on UsageException catch (error) {
    stderr.writeln(error);
    exitCode = 64;
  }
}
