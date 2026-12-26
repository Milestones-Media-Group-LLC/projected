import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import 'package:projected_stadium/projected_stadium.dart';

void main() => runApp(const ProjectedStadiumExampleApp());

class ProjectedStadiumExampleApp extends StatefulWidget {
  const ProjectedStadiumExampleApp({super.key});

  @override
  State<ProjectedStadiumExampleApp> createState() =>
      _ProjectedStadiumExampleAppState();
}

class _ProjectedStadiumExampleAppState
    extends State<ProjectedStadiumExampleApp> {
  bool _selected = true;

  @override
  Widget build(BuildContext context) {
    final TypedProjectedThemePack<StadiumTokens> pack = stadiumThemePackPreset(
      StadiumPreset.nightStadium,
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: ProjectedThemePackScope(
        pack: pack,
        child: Container(
          color: pack.tokens.canvas,
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const StadiumLiveBadge(
                status: StadiumLiveStatus.live,
                label: 'LIVE',
              ),
              const SizedBox(height: 16),
              StadiumPlayTagButton(
                label: 'TOUCHDOWN',
                shortcutHint: 'T',
                selected: _selected,
                onPressed: () => setState(() => _selected = !_selected),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
