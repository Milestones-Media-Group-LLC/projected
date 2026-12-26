import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import 'package:projected_chronos/projected_chronos.dart';

void main() => runApp(const ChronosExampleApp());

class ChronosExampleApp extends StatefulWidget {
  const ChronosExampleApp({super.key});

  @override
  State<ChronosExampleApp> createState() => _ChronosExampleAppState();
}

class _ChronosExampleAppState extends State<ChronosExampleApp> {
  ChronosTheme _preset = ChronosTheme.lcars;
  bool _telemetryOnline = true;

  @override
  Widget build(BuildContext context) {
    final TypedProjectedThemePack<ChronosTokens> pack = chronosThemePackPreset(
      _preset,
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: ChronosThemeScope(
        tokens: pack.tokens,
        child: ProjectedThemePackScope(
          pack: pack,
          child: Container(
            color: pack.tokens.background,
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ChronosButton.filled(
                  onPressed: () {
                    setState(() {
                      _preset = _preset == ChronosTheme.lcars
                          ? ChronosTheme.tokyoNight
                          : ChronosTheme.lcars;
                    });
                  },
                  child: Text('Switch Preset (${_preset.name})'),
                ),
                const SizedBox(height: 16),
                ChronosSwitch(
                  value: _telemetryOnline,
                  onChanged: (bool value) =>
                      setState(() => _telemetryOnline = value),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
