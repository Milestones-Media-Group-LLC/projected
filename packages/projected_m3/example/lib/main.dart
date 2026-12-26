import 'package:material_ui/material_ui.dart';
import 'package:projected/projected.dart';
import 'package:projected_m3/projected_m3.dart';

void main() => runApp(const ProjectedM3ExampleApp());

class ProjectedM3ExampleApp extends StatefulWidget {
  const ProjectedM3ExampleApp({super.key});

  @override
  State<ProjectedM3ExampleApp> createState() => _ProjectedM3ExampleAppState();
}

class _ProjectedM3ExampleAppState extends State<ProjectedM3ExampleApp> {
  bool _enabled = true;
  int _clicks = 0;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F46E5)),
      useMaterial3: true,
    );

    return MaterialApp(
      theme: theme,
      home: ProjectedThemePackScope(
        pack: m3ThemePack(theme.colorScheme.toM3Tokens()),
        child: Scaffold(
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                M3Button.filled(
                  onPressed: () => setState(() => _clicks++),
                  child: Text('M3 Projected Clicks: $_clicks'),
                ),
                const SizedBox(height: 16),
                M3Switch(
                  value: _enabled,
                  onChanged: (bool value) => setState(() => _enabled = value),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
