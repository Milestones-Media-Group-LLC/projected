import 'dart:convert';

class TokenMetadata {
  final Map<String, dynamic> colors;
  final Map<String, dynamic> dimensions;

  TokenMetadata({required this.colors, required this.dimensions});

  factory TokenMetadata.fromJson(String jsonStr) {
    final Map<String, dynamic> data = json.decode(jsonStr);

    // Simplistic W3C Token parsing for Milestone D
    final colors = <String, dynamic>{};
    final dimensions = <String, dynamic>{};

    // Assume flat structure for testing or traverse W3C format
    void traverse(Map<String, dynamic> node, String path) {
      for (final entry in node.entries) {
        if (entry.value is Map) {
          final Map<String, dynamic> valMap =
              Map<String, dynamic>.from(entry.value);
          final newPath = path.isEmpty ? entry.key : path.isEmpty ? entry.key : '$path-${entry.key}';
          if (valMap.containsKey('\$value')) {
            final type = valMap['\$type'] ?? 'color';
            if (type == 'color') {
              colors[newPath] = valMap['\$value'];
            } else if (type == 'dimension') {
              dimensions[newPath] = valMap['\$value'];
            }
          } else if (valMap.containsKey('value')) {
            // Fallback for non w3c strict
            final type = valMap['type'] ?? 'color';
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

    traverse(data, '');

    return TokenMetadata(colors: colors, dimensions: dimensions);
  }
}
