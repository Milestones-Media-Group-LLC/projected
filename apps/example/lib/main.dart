import 'package:material_ui/material_ui.dart';
import 'package:projected/projected.dart';

import 'galleries/material_gallery.dart';
import 'galleries/cupertino_gallery.dart';
import 'galleries/chronos_gallery.dart';
import 'galleries/theme_pack_gallery.dart';

void main() {
  runApp(const GalleryApp());
}

class GalleryApp extends StatefulWidget {
  const GalleryApp({super.key});

  @override
  State<GalleryApp> createState() => _GalleryAppState();
}

class _GalleryAppState extends State<GalleryApp> {
  bool _isDark = false;
  int _currentIndex = 0;
  InputModality _inputModality = InputModality.precisionMouse;

  void _toggleTheme() {
    setState(() {
      _isDark = !_isDark;
    });
  }

  void _toggleInputModality() {
    setState(() {
      _inputModality = _inputModality == InputModality.precisionMouse
          ? InputModality.touch
          : InputModality.precisionMouse;
    });
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  PlatformTarget _buildPlatformTarget(BuildContext context) {
    final Size size = MediaQuery.maybeSizeOf(context) ?? const Size(800, 600);
    final WindowClass windowClass = WindowClass.fromWidth(size.width);
    final double textScaleFactor =
        (MediaQuery.maybeTextScalerOf(context) ?? TextScaler.noScaling).scale(
          1.0,
        );
    if (_inputModality == InputModality.touch) {
      return AndroidTarget(
        input: InputModality.touch,
        windowClass: windowClass,
        textScaleFactor: textScaleFactor,
      );
    }
    return LinuxTarget(
      input: InputModality.precisionMouse,
      windowClass: windowClass,
      textScaleFactor: textScaleFactor,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isTouch = _inputModality == InputModality.touch;

    // Chronos has its own theme and scaffold system, but we wrap the shell in MaterialApp for the bottom nav
    return MaterialApp(
      title: 'Projected Gallery',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      home: Builder(
        builder: (BuildContext innerContext) {
          final PlatformTarget platformTarget = _buildPlatformTarget(
            innerContext,
          );
          return Scaffold(
            appBar:
                _currentIndex ==
                    2 // Chronos handles its own header, skip app bar
                ? null
                : AppBar(
                    title: Text(
                      const <String>[
                        'Projected M3 Gallery',
                        'Projected Cupertino Gallery',
                        'Projected Chronos Gallery',
                        'Projected Theme Packs',
                      ][_currentIndex],
                    ),
                    actions: <Widget>[
                      IconButton(
                        tooltip: isTouch ? 'Input: Touch' : 'Input: Mouse',
                        icon: Icon(isTouch ? Icons.touch_app : Icons.mouse),
                        onPressed: _toggleInputModality,
                      ),
                      IconButton(
                        icon: Icon(
                          _isDark ? Icons.light_mode : Icons.dark_mode,
                        ),
                        onPressed: _toggleTheme,
                      ),
                    ],
                  ),
            body: ProjectedPlatformScope(
              target: platformTarget,
              child: IndexedStack(
                index: _currentIndex,
                children: <Widget>[
                  const MaterialGallery(),
                  const CupertinoGallery(),
                  ChronosGallery(
                    inputModality: _inputModality,
                    onToggleInputModality: _toggleInputModality,
                  ),
                  ThemePackGallery(isDark: _isDark),
                ],
              ),
            ),
            bottomNavigationBar: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              currentIndex: _currentIndex,
              onTap: _onTabTapped,
              items: const <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  icon: Icon(Icons.android),
                  label: 'Material 3',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.apple),
                  label: 'Cupertino',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.watch),
                  label: 'Chronos',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.palette),
                  label: 'Packs',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
