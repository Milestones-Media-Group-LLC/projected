import 'dart:convert';

/// Parsed W3C Design Tokens metadata separated into color and dimension maps.
class TokenMetadata {
  final Map<String, Object?> colors;
  final Map<String, Object?> dimensions;

  TokenMetadata({required this.colors, required this.dimensions});

  factory TokenMetadata.fromJson(String jsonStr) {
    final decoded = json.decode(jsonStr);
    if (decoded is! Map<String, Object?>) {
      throw const FormatException('Expected top-level JSON object for tokens.');
    }

    final colors = <String, Object?>{};
    final dimensions = <String, Object?>{};

    void traverse(Map<String, Object?> node, String path) {
      for (final entry in node.entries) {
        final rawValue = entry.value;
        if (rawValue is Map) {
          final valMap = Map<String, Object?>.from(rawValue);
          final newPath = path.isEmpty ? entry.key : '$path-${entry.key}';
          if (valMap.containsKey('\$value')) {
            final type = (valMap['\$type'] ?? 'color').toString();
            if (type == 'color') {
              colors[newPath] = valMap['\$value'];
            } else if (type == 'dimension') {
              dimensions[newPath] = valMap['\$value'];
            }
          } else if (valMap.containsKey('value')) {
            final type = (valMap['type'] ?? 'color').toString();
            if (type == 'color') {
              colors[newPath] = valMap['value'];
            } else if (type == 'dimension' || type == 'sizing') {
              dimensions[newPath] = valMap['value'];
            }
          } else {
            traverse(valMap, newPath);
          }
        }
      }
    }

    traverse(decoded, '');

    return TokenMetadata(colors: colors, dimensions: dimensions);
  }
}
