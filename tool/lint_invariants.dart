import 'dart:io';

const List<String> _uiLibForbidden = <String>[
  'package:flutter/material.dart',
  'package:flutter/cupertino.dart',
  'package:material_ui/',
  'package:cupertino_ui/',
];

const List<String> _legacyBundledUi = <String>[
  'package:flutter/material.dart',
  'package:flutter/cupertino.dart',
  'package:flutter/src/material/',
  'package:flutter/src/cupertino/',
];

const List<String> _suites = <String>[
  'projected_m3',
  'projected_cupertino',
  'projected_chronos',
];

void main() {
  final Directory root = Directory.current;
  final List<String> violations = <String>[];

  _checkPureLibraries(root, violations);
  _checkSuiteIsolation(root, violations);
  _checkWorkspaceHygiene(root, violations);
  _checkGenericCoreContracts(root, violations);
  _checkAdapterContainment(root, violations);
  _checkSeparatedUiAndVersions(root, violations);

  if (violations.isNotEmpty) {
    stderr.writeln(
      'Invariant check failed with ${violations.length} violation(s):',
    );
    for (final String v in violations) {
      stderr.writeln('  - $v');
    }
    exitCode = 1;
    return;
  }

  stdout.writeln('All architectural invariants passed (INV-01..INV-08).');
}

void _checkPureLibraries(Directory root, List<String> violations) {
  _scanImports(
    Directory('${root.path}/packages/projected/lib'),
    forbidden: _uiLibForbidden,
    ruleId: 'INV-01',
    violations: violations,
  );
  for (final String pkg in const <String>[
    'projected_benchmark',
    'projected_chronos',
  ]) {
    _scanImports(
      Directory('${root.path}/packages/$pkg/lib'),
      forbidden: _uiLibForbidden,
      ruleId: 'INV-02',
      violations: violations,
    );
  }
  for (final String dir in const <String>['lib', 'bin']) {
    _scanImports(
      Directory('${root.path}/packages/projected_cli/$dir'),
      forbidden: const <String>['package:flutter/'],
      ruleId: 'INV-03',
      violations: violations,
    );
  }
}

void _checkSuiteIsolation(Directory root, List<String> violations) {
  for (final String suite in _suites) {
    final List<String> forbidden = <String>[
      for (final String other in _suites)
        if (other != suite) 'package:$other/',
    ];
    _scanImports(
      Directory('${root.path}/packages/$suite/lib'),
      forbidden: forbidden,
      ruleId: 'INV-04',
      violations: violations,
    );
  }
}

void _checkWorkspaceHygiene(Directory root, List<String> violations) {
  const List<String> legacy = <String>[
    'lib',
    'test',
    'SAVEPOINT.yaml',
    'audit_plan.yaml',
    'melos.yaml',
  ];
  for (final String path in legacy) {
    final String full = '${root.path}/$path';
    if (Directory(full).existsSync() || File(full).existsSync()) {
      violations.add('INV-05: Legacy root artifact still exists: $path');
    }
  }
}

void _checkGenericCoreContracts(Directory root, List<String> violations) {
  const List<String> genericFiles = <String>[
    'packages/projected/lib/src/contracts/projected_state_interface.dart',
    'packages/projected/lib/src/contracts/projected_intent_interface.dart',
    'packages/projected/lib/src/contracts/projection_matrix.dart',
    'packages/projected/lib/src/cache/cached_projection_matrix.dart',
    'packages/projected/lib/src/primitives/interactive_boundary.dart',
  ];
  for (final String rel in genericFiles) {
    final File file = File('${root.path}/$rel');
    if (!file.existsSync()) {
      violations.add('INV-06: Missing generic core file: $rel');
      continue;
    }
    if (file.readAsStringSync().contains('InteractionPhase')) {
      violations.add(
        'INV-06: $rel hardcodes InteractionPhase instead of generic TState',
      );
    }
  }
}

void _checkAdapterContainment(Directory root, List<String> violations) {
  _scanTokenOutside(
    Directory('${root.path}/packages/projected_m3/lib'),
    allowedSubpath: '/adapters/',
    pattern: 'toM3Tokens()',
    ruleId: 'INV-07',
    violations: violations,
    onlyDefinitions: true,
  );
  _scanTokenOutside(
    Directory('${root.path}/packages/projected_cupertino/lib'),
    allowedSubpath: '/adapters/',
    pattern: 'toCupertinoTokens()',
    ruleId: 'INV-07',
    violations: violations,
    onlyDefinitions: true,
  );
}

void _checkSeparatedUiAndVersions(Directory root, List<String> violations) {
  for (final String dir in const <String>['packages', 'apps']) {
    _scanImports(
      Directory('${root.path}/$dir'),
      forbidden: _legacyBundledUi,
      ruleId: 'INV-08',
      violations: violations,
    );
  }
  final File versionFile = File('${root.path}/VERSION');
  if (!versionFile.existsSync()) {
    violations.add('INV-08: Missing root VERSION file.');
    return;
  }
  final String expected = versionFile.readAsStringSync().trim();
  final List<File> manifests = _findPubspecs(
    Directory('${root.path}/packages'),
  );
  for (final File manifest in manifests) {
    final String content = manifest.readAsStringSync();
    if (RegExp(
      r'''^publish_to:\s*["']?none''',
      multiLine: true,
    ).hasMatch(content)) {
      continue;
    }
    final String? found = _readPubspecVersion(manifest);
    if (found != expected) {
      final String rel = manifest.path.replaceFirst('${root.path}/', '');
      violations.add(
        'INV-08: $rel version "$found" does not match VERSION "$expected"',
      );
    }
  }
}

List<File> _findPubspecs(Directory parent) {
  if (!parent.existsSync()) return const <File>[];
  return parent
      .listSync()
      .whereType<Directory>()
      .map((Directory d) => File('${d.path}/pubspec.yaml'))
      .where((File f) => f.existsSync())
      .toList()
    ..sort((File a, File b) => a.path.compareTo(b.path));
}

String? _readPubspecVersion(File manifest) {
  for (final String raw in manifest.readAsLinesSync()) {
    final String line = raw.trim();
    if (line.startsWith('version:')) {
      return line.substring('version:'.length).trim();
    }
  }
  return null;
}

void _scanImports(
  Directory dir, {
  required List<String> forbidden,
  required String ruleId,
  required List<String> violations,
}) {
  if (!dir.existsSync()) {
    violations.add('$ruleId: Expected directory does not exist: ${dir.path}');
    return;
  }
  for (final File file in _dartFilesIn(dir)) {
    _scanFileImports(file, forbidden, ruleId, violations);
  }
}

void _scanFileImports(
  File file,
  List<String> forbidden,
  String ruleId,
  List<String> violations,
) {
  final String relPath = file.path.replaceFirst(
    '${Directory.current.path}/',
    '',
  );
  final List<String> lines = file.readAsLinesSync();
  for (int i = 0; i < lines.length; i++) {
    final String line = lines[i].trim();
    if (!line.startsWith('import ') && !line.startsWith('export ')) continue;
    for (final String pattern in forbidden) {
      if (line.contains(pattern)) {
        violations.add(
          '$ruleId: $relPath:${i + 1} forbidden reference "$pattern" ($line)',
        );
      }
    }
  }
}

void _scanTokenOutside(
  Directory dir, {
  required String allowedSubpath,
  required String pattern,
  required String ruleId,
  required List<String> violations,
  bool onlyDefinitions = false,
}) {
  if (!dir.existsSync()) return;
  for (final File file in _dartFilesIn(dir)) {
    if (file.path.contains(allowedSubpath)) continue;
    final String content = file.readAsStringSync();
    if (!content.contains(pattern)) continue;
    if (onlyDefinitions && !content.contains('extension ')) continue;
    final String rel = file.path.replaceFirst('${Directory.current.path}/', '');
    violations.add('$ruleId: Adapter definition "$pattern" leaked into $rel');
  }
}

List<File> _dartFilesIn(Directory dir) {
  final List<File> files = dir
      .listSync(recursive: true)
      .whereType<File>()
      .where(
        (File f) =>
            f.path.endsWith('.dart') &&
            !f.path.contains('/.dart_tool/') &&
            !f.path.contains('/build/'),
      )
      .toList();
  files.sort((File a, File b) => a.path.compareTo(b.path));
  return files;
}
