import 'dart:io';

void main() {
  final root = Directory.current;
  final violations = <String>[];

  // INV-01: Pure headless core (`packages/projected/lib/`) must not import material or cupertino.
  _scanImports(
    Directory('${root.path}/packages/projected/lib'),
    forbidden: const [
      'package:flutter/material.dart',
      'package:flutter/cupertino.dart',
      'package:material_ui/',
      'package:cupertino_ui/',
    ],
    ruleId: 'INV-01',
    violations: violations,
  );

  // INV-02: Pure Chronos & Stadium (`packages/projected_chronos/lib/`, `packages/projected_stadium/lib/`) must not import material or cupertino.
  _scanImports(
    Directory('${root.path}/packages/projected_chronos/lib'),
    forbidden: const [
      'package:flutter/material.dart',
      'package:flutter/cupertino.dart',
      'package:material_ui/',
      'package:cupertino_ui/',
    ],
    ruleId: 'INV-02',
    violations: violations,
  );
  _scanImports(
    Directory('${root.path}/packages/projected_stadium/lib'),
    forbidden: const [
      'package:flutter/material.dart',
      'package:flutter/cupertino.dart',
      'package:material_ui/',
      'package:cupertino_ui/',
    ],
    ruleId: 'INV-02',
    violations: violations,
  );

  // INV-03: Pure Dart CLI (`packages/projected_cli/lib/` and `bin/`) must not import Flutter.
  _scanImports(
    Directory('${root.path}/packages/projected_cli/lib'),
    forbidden: const ['package:flutter/'],
    ruleId: 'INV-03',
    violations: violations,
  );
  _scanImports(
    Directory('${root.path}/packages/projected_cli/bin'),
    forbidden: const ['package:flutter/'],
    ruleId: 'INV-03',
    violations: violations,
  );

  // INV-04: Suite isolation across projected_m3, projected_cupertino, projected_chronos, and projected_stadium.
  _scanImports(
    Directory('${root.path}/packages/projected_m3/lib'),
    forbidden: const [
      'package:projected_cupertino/',
      'package:projected_chronos/',
      'package:projected_stadium/',
    ],
    ruleId: 'INV-04',
    violations: violations,
  );
  _scanImports(
    Directory('${root.path}/packages/projected_cupertino/lib'),
    forbidden: const [
      'package:projected_m3/',
      'package:projected_chronos/',
      'package:projected_stadium/',
    ],
    ruleId: 'INV-04',
    violations: violations,
  );
  _scanImports(
    Directory('${root.path}/packages/projected_chronos/lib'),
    forbidden: const [
      'package:projected_m3/',
      'package:projected_cupertino/',
      'package:projected_stadium/',
    ],
    ruleId: 'INV-04',
    violations: violations,
  );
  _scanImports(
    Directory('${root.path}/packages/projected_stadium/lib'),
    forbidden: const [
      'package:projected_m3/',
      'package:projected_cupertino/',
      'package:projected_chronos/',
    ],
    ruleId: 'INV-04',
    violations: violations,
  );

  // INV-05: No legacy root artifacts remain.
  for (final legacyPath in const [
    'lib',
    'test',
    'SAVEPOINT.yaml',
    'audit_plan.yaml',
    'melos.yaml',
  ]) {
    final full = '${root.path}/$legacyPath';
    if (Directory(full).existsSync() || File(full).existsSync()) {
      violations.add('INV-05: Legacy root artifact still exists: $legacyPath');
    }
  }

  // INV-08: Use separated UI libraries (material_ui / cupertino_ui) instead of legacy bundled Flutter UI libraries.
  const legacyBundledUiPatterns = [
    'package:flutter/material.dart',
    'package:flutter/cupertino.dart',
    'package:flutter/src/material/',
    'package:flutter/src/cupertino/',
  ];
  _scanImports(
    Directory('${root.path}/packages'),
    forbidden: legacyBundledUiPatterns,
    ruleId: 'INV-08',
    violations: violations,
  );
  _scanImports(
    Directory('${root.path}/apps'),
    forbidden: legacyBundledUiPatterns,
    ruleId: 'INV-08',
    violations: violations,
  );

  if (violations.isNotEmpty) {
    stderr.writeln(
      'Invariant check failed with ${violations.length} violation(s):',
    );
    for (final v in violations) {
      stderr.writeln('  - $v');
    }
    exitCode = 1;
    return;
  }

  stdout.writeln(
    'All architectural invariants passed (INV-01..INV-05, INV-08).',
  );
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

  final entities = dir.listSync(recursive: true)
    ..sort((a, b) => a.path.compareTo(b.path));

  for (final entity in entities) {
    if (entity is! File || !entity.path.endsWith('.dart')) continue;
    final relPath = entity.path.replaceFirst('${Directory.current.path}/', '');
    if (relPath.contains('/.dart_tool/') || relPath.contains('/build/')) {
      continue;
    }
    final lines = entity.readAsLinesSync();
    for (var i = 0; i < lines.length; i++) {
      final line = lines[i].trim();
      if (!line.startsWith('import ') && !line.startsWith('export ')) continue;
      for (final pattern in forbidden) {
        if (line.contains(pattern)) {
          violations.add(
            '$ruleId: $relPath:${i + 1} forbidden reference "$pattern" ($line)',
          );
        }
      }
    }
  }
}
