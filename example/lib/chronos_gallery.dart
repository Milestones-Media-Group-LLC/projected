import 'package:flutter/material.dart' show Material, MaterialType, DropdownButton, DropdownMenuItem, Column, MainAxisAlignment;
import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import 'package:projected/chronos.dart';

class ChronosGallery extends StatefulWidget {
  const ChronosGallery({super.key});

  @override
  State<ChronosGallery> createState() => _ChronosGalleryState();
}

class _ChronosGalleryState extends State<ChronosGallery> {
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
              style: TextStyle(
                  color: _currentTheme.tokens.foreground,
                  fontFamily: 'monospace'),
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
            Text('Chronos Standard Interaction',
                style: TextStyle(
                    color: _currentTheme.tokens.foreground,
                    fontSize: 18,
                    fontFamily: 'monospace')),
            const SizedBox(height: 16),
            ProjectedButton.chronos(
              tokens: _currentTheme.tokens,
              onTap: () {},
              child: const Text('ENGAGE BOOST'),
            ),
            const SizedBox(height: 32),
            Text('Chronos Custom Interaction',
                style: TextStyle(
                    color: _currentTheme.tokens.foreground,
                    fontSize: 18,
                    fontFamily: 'monospace')),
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
