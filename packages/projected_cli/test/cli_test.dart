import 'dart:io';
import 'package:test/test.dart';

void main() {
  test('CLI init command scaffolds yaml', () async {
    final result = Process.runSync('dart', ['bin/projected.dart', 'init']);
    expect(result.stdout, contains('Created projected.yaml'));

    final file = File('projected.yaml');
    expect(file.existsSync(), isTrue);
    file.deleteSync();
  });

  test('CLI add command ejects template', () async {
    final result = Process.runSync(
        'dart', ['bin/projected.dart', 'add', 'button', '-o', 'test_out']);
    expect(result.stdout, contains('Component button added at'));

    final file = File('test_out/button.dart');
    expect(file.existsSync(), isTrue);
    expect(file.readAsStringSync(), contains('// Ejected button template'));

    Directory('test_out').deleteSync(recursive: true);
  });

  test('CLI add command prevents path traversal', () async {
    final result = Process.runSync(
        'dart', ['bin/projected.dart', 'add', '../button', '-o', 'test_out']);
    expect(result.stdout, contains('Invalid component name. Path separators and ".." are not allowed.'));

    final file = File('button.dart'); // Would be created in the current directory if vulnerable
    expect(file.existsSync(), isFalse);

    if (Directory('test_out').existsSync()) {
      Directory('test_out').deleteSync(recursive: true);
    }
  });
}
