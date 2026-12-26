import 'package:code_builder/code_builder.dart';
import 'package:dart_style/dart_style.dart';

import 'token_parser.dart';

/// Emits formatted Dart token constants from [TokenMetadata].
class TokenEmitter {
  String emit(TokenMetadata tokens) {
    final library = Library(
      (b) => b
        ..directives.add(Directive.import('package:flutter/widgets.dart'))
        ..body.add(
          Class(
            (c) => c
              ..name = 'AppTokens'
              ..fields.addAll([
                for (final colorEntry in tokens.colors.entries)
                  Field(
                    (f) => f
                      ..name = colorEntry.key.replaceAll('-', '_')
                      ..static = true
                      ..modifier = FieldModifier.constant
                      ..type = refer('Color')
                      ..assignment = Code(
                        _parseColor(colorEntry.value.toString()),
                      ),
                  ),
                for (final dimEntry in tokens.dimensions.entries)
                  Field(
                    (f) => f
                      ..name = dimEntry.key.replaceAll('-', '_')
                      ..static = true
                      ..modifier = FieldModifier.constant
                      ..type = refer('double')
                      ..assignment = Code(
                        _parseDimension(dimEntry.value.toString()),
                      ),
                  ),
              ]),
          ),
        ),
    );

    final emitter = DartEmitter(allocator: Allocator.simplePrefixing());
    final source = library.accept(emitter).toString();
    return DartFormatter(languageVersion: DartFormatter.latestLanguageVersion)
        .format(source);
  }

  String _parseColor(String color) {
    if (color.startsWith('#')) {
      var hex = color.substring(1);
      if (hex.length == 6) hex = 'FF$hex';
      return 'Color(0x${hex.toUpperCase()})';
    }
    return 'Color(0xFF000000)';
  }

  String _parseDimension(String dim) {
    return dim.replaceAll(RegExp(r'[a-zA-Z]'), '');
  }
}
