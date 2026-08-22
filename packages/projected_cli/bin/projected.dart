import 'dart:io';
import 'package:args/command_runner.dart';
import 'package:projected_cli/projected_cli.dart';
import 'package:path/path.dart' as p;

class ImportCommand extends Command {
  @override
  final name = 'import';
  @override
  final description =
      'Compiles token JSON into typed Dart models and projection matrices.';

  ImportCommand() {
    argParser.addOption('output',
        abbr: 'o',
        defaultsTo: 'lib/tokens',
        help: 'Output directory for generated tokens');
  }

  @override
  void run() {
    if (argResults!.rest.isEmpty) {
      stdout.writeln('Please provide a path to the tokens.json file.');
      return;
    }

    final inputPath = argResults!.rest.first;
    final file = File(inputPath);
    if (!file.existsSync()) {
      stdout.writeln('File not found: \$inputPath');
      return;
    }

    final outDir = Directory(argResults!['output']);
    if (!outDir.existsSync()) {
      outDir.createSync(recursive: true);
    }

    final jsonStr = file.readAsStringSync();
    final metadata = TokenMetadata.fromJson(jsonStr);
    final code = TokenEmitter().emit(metadata);

    final outPath = p.join(outDir.path, 'app_tokens.g.dart');
    File(outPath).writeAsStringSync(code);

    stdout.writeln('Tokens generated at: \$outPath');
  }
}

class AddCommand extends Command {
  @override
  final name = 'add';
  @override
  final description =
      'Ejects headless component templates and pre-bound projectors into the local project.';

  AddCommand() {
    argParser.addOption('output',
        abbr: 'o',
        defaultsTo: 'lib/ui',
        help: 'Output directory for UI components');
  }

  @override
  void run() {
    if (argResults!.rest.isEmpty) {
      stdout.writeln('Please specify a component to add (e.g., button, card, surface).');
      return;
    }

    final component = argResults!.rest.first;

    if (component.contains('/') || component.contains(r'\') || component.contains('..')) {
      throw UsageException('Invalid component name. Path separators and ".." are not allowed.', argParser.usage);
    }

    final outDir = Directory(argResults!['output']);
    if (!outDir.existsSync()) {
      outDir.createSync(recursive: true);
    }

    final outPath = p.join(outDir.path, '$component.dart');
    File(outPath).writeAsStringSync('// Ejected $component template\n');
    stdout.writeln('Component $component added at $outPath');
  }
}

class InitCommand extends Command {
  @override
  final name = 'init';
  @override
  final description = 'Scaffolds a default projected.yaml configuration.';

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

void main(List<String> args) {
  final runner =
      CommandRunner('projected', 'Deterministic state projections CLI tool.')
        ..addCommand(ImportCommand())
        ..addCommand(AddCommand())
        ..addCommand(InitCommand());

  runner.run(args).catchError((error) {
    if (error is! UsageException) throw error;
    stdout.writeln(error);
    exit(64); // Exit code 64 indicates a usage error.
  });
}
