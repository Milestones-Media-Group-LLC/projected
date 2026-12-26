import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:projected/projected.dart';
import 'package:projected_cupertino/projected_cupertino.dart';

void main() => runApp(const ProjectedCupertinoExampleApp());

class ProjectedCupertinoExampleApp extends StatefulWidget {
  const ProjectedCupertinoExampleApp({super.key});

  @override
  State<ProjectedCupertinoExampleApp> createState() =>
      _ProjectedCupertinoExampleAppState();
}

class _ProjectedCupertinoExampleAppState
    extends State<ProjectedCupertinoExampleApp> {
  bool _enabled = true;
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    const CupertinoThemeData theme = CupertinoThemeData(
      brightness: Brightness.light,
      primaryColor: CupertinoColors.activeBlue,
    );

    return CupertinoApp(
      theme: theme,
      home: ProjectedThemePackScope(
        pack: cupertinoThemePack(theme.toCupertinoTokens()),
        child: CupertinoPageScaffold(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                CupertinoProjectedButton.filled(
                  onPressed: () => setState(() => _taps++),
                  child: Text('Cupertino Taps: $_taps'),
                ),
                const SizedBox(height: 16),
                CupertinoProjectedSwitch(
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
