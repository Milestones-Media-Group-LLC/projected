import 'package:test/test.dart';
import 'package:projected_cli/projected_cli.dart';

void main() {
  test('Token Parsing & Emitting W3C', () {
    const json = '''
    {
      "color": {
        "primary": {
          "\$value": "#0055FF",
          "\$type": "color"
        }
      },
      "spacing": {
        "small": {
          "\$value": "8px",
          "\$type": "dimension"
        }
      }
    }
    ''';

    final metadata = TokenMetadata.fromJson(json);
    expect(metadata.colors['color-primary'], '#0055FF');
    expect(metadata.dimensions['spacing-small'], '8px');

    final emitter = TokenEmitter();
    final code = emitter.emit(metadata);

    expect(code.contains('Color(0xFF0055FF)'), isTrue);
    expect(code.contains('static const double spacing_small = 8;'), isTrue);
  });
}
