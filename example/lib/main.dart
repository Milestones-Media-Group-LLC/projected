import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart' show MaterialApp, DropdownButton, DropdownMenuItem, Material, MaterialType;
import 'package:projected/projected.dart';
import 'package:projected/chronos.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ScaffoldWidget(),
    );
  }
}

class ScaffoldWidget extends StatefulWidget {
  const ScaffoldWidget({super.key});

  @override
  State<ScaffoldWidget> createState() => _ScaffoldWidgetState();
}

class _ScaffoldWidgetState extends State<ScaffoldWidget> {
  ChronosTheme _currentTheme = ChronosTheme.lcars;

  @override
  Widget build(BuildContext context) {
    return LcarsScaffold(
      tokens: _currentTheme.tokens,
      telemetryHeader: 'SYS.GRID // 04',
      stardate: '432.8',
      navigationRail: Column(
        children: [
          Material(
            type: MaterialType.transparency,
            child: DropdownButton<ChronosTheme>(
              value: _currentTheme,
              dropdownColor: _currentTheme.tokens.surface,
            style: TextStyle(color: _currentTheme.tokens.foreground, fontFamily: 'monospace'),
            items: ChronosTheme.values.map((theme) {
              return DropdownMenuItem(
                value: theme,
                child: Text(theme.name),
              );
            }).toList(),
              onChanged: (theme) {
                if (theme != null) {
                  setState(() {
                    _currentTheme = theme;
                  });
                }
              },
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Chronos Standard Interaction', style: TextStyle(color: _currentTheme.tokens.foreground, fontSize: 18, fontFamily: 'monospace')),
            const SizedBox(height: 16),
            ProjectedButton.chronos(
              tokens: _currentTheme.tokens,
              onTap: () {},
              child: const Text('ENGAGE BOOST'),
            ),
            const SizedBox(height: 32),
            Text('Chronos Custom Interaction', style: TextStyle(color: _currentTheme.tokens.foreground, fontSize: 18, fontFamily: 'monospace')),
            const SizedBox(height: 16),
            ProjectedButton.chronos(
              tokens: _currentTheme.tokens,
              explicitState: InteractionPhase.focused,
              child: const Text('FOCUSED RETICLE'),
            ),
          ],
        ),
      ),
    );
  }
}

enum CustomState implements ProjectedStateInterface {
  normal,
  loading,
  error;

  @override
  bool get isInteractive => this == CustomState.normal;

  @override
  String get stateName => name;
}
