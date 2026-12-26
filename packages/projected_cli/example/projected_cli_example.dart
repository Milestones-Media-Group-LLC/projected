import 'dart:io';

import 'package:projected_cli/projected_cli.dart';

void main() {
  const String tokenJson = '''
{
  "brand": {
    "primary": { "\$type": "color", "\$value": "#00D4AA" },
    "radius": { "\$type": "dimension", "\$value": "12px" }
  }
}
''';

  final TokenMetadata tokens = TokenMetadata.fromJson(tokenJson);
  final String generatedTokens = TokenEmitter().emit(tokens);
  stdout.writeln(generatedTokens);

  final PackScaffoldFiles scaffold = PackScaffoldEmitter().emit('brand_pack');
  stdout.writeln('Scaffolded ${scaffold.files.length} files for brand_pack.');
}
