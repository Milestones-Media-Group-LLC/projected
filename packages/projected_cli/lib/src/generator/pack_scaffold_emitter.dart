import 'package:dart_style/dart_style.dart';

import 'pack_definition_template.dart';
import 'pack_projectors_a_template.dart';
import 'pack_projectors_b_template.dart';
import 'pack_tokens_template.dart';

/// Generated source files and identifiers emitted by [PackScaffoldEmitter].
class PackScaffoldFiles {
  final String packName;
  final String classPrefix;
  final String variablePrefix;
  final Map<String, String> files;

  const PackScaffoldFiles({
    required this.packName,
    required this.classPrefix,
    required this.variablePrefix,
    required this.files,
  });
}

/// Scaffolds a standalone `projected` theme pack (tokens, projectors, and pack definition).
class PackScaffoldEmitter {
  static final RegExp _identifierPattern = RegExp(r'^[a-z][a-z0-9_]*$');

  static const String _flutterWidgetsImport =
      "import 'package:"
      "flutter/widgets.dart';";
  static const String _projectedImport =
      "import 'package:"
      "projected/projected.dart';";

  final DartFormatter _formatter = DartFormatter(
    languageVersion: DartFormatter.latestLanguageVersion,
  );

  PackScaffoldFiles emit(String packName) {
    if (!_identifierPattern.hasMatch(packName)) {
      throw ArgumentError.value(
        packName,
        'packName',
        'Expected lowercase snake_case identifier matching ^[a-z][a-z0-9_]*\$.',
      );
    }

    final List<String> segments = packName
        .split('_')
        .where((String s) => s.isNotEmpty)
        .toList();
    final String classPrefix = segments
        .map((String s) => '${s[0].toUpperCase()}${s.substring(1)}')
        .join();
    final String variablePrefix =
        '${classPrefix[0].toLowerCase()}${classPrefix.substring(1)}';
    final Map<String, String> vars = <String, String>{
      'FLUTTERWIDGETSIMPORT': _flutterWidgetsImport,
      'PROJECTEDIMPORT': _projectedImport,
      'TOKENSCLASS': '${classPrefix}Tokens',
      'BANNERSLOT': '${variablePrefix}BannerSlot',
      'CLASSPREFIX': classPrefix,
      'VARIABLEPREFIX': variablePrefix,
      'PACKNAME': packName,
      'TOKENSFILENAME': '${packName}_tokens.dart',
      'PROJECTORSFILENAME': '${packName}_projectors.dart',
      'PACKFILENAME': '${packName}_theme_pack.dart',
    };

    final Map<String, String> files = <String, String>{
      vars['TOKENSFILENAME']!: _format(kPackTokensTemplate, vars),
      vars['PROJECTORSFILENAME']!: _format(
        '$kPackProjectorsPartATemplate\n$kPackProjectorsPartBTemplate',
        vars,
      ),
      vars['PACKFILENAME']!: _format(kPackDefinitionTemplate, vars),
      '$packName.dart': _format(kPackBarrelTemplate, vars),
    };

    return PackScaffoldFiles(
      packName: packName,
      classPrefix: classPrefix,
      variablePrefix: variablePrefix,
      files: Map<String, String>.unmodifiable(files),
    );
  }

  String _format(String template, Map<String, String> vars) {
    String rendered = template;
    for (final MapEntry<String, String> entry in vars.entries) {
      rendered = rendered.replaceAll('{{${entry.key}}}', entry.value);
    }
    return _formatter.format(rendered);
  }
}
