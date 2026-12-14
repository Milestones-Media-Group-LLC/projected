import 'package:flutter/material.dart';

import 'galleries/material_gallery.dart';
import 'galleries/cupertino_gallery.dart';
import 'galleries/chronos_gallery.dart';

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

  void _toggleTheme() {
    setState(() {
      _isDark = !_isDark;
    });
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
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
      home: Scaffold(
        appBar:
            _currentIndex ==
                2 // Chronos handles its own header, skip app bar
            ? null
            : AppBar(
                title: Text(
                  [
                    'Projected M3 Gallery',
                    'Projected Cupertino Gallery',
                    'Projected Chronos Gallery',
                  ][_currentIndex],
                ),
                actions: [
                  IconButton(
                    icon: Icon(_isDark ? Icons.light_mode : Icons.dark_mode),
                    onPressed: _toggleTheme,
                  ),
                ],
              ),
        body: IndexedStack(
          index: _currentIndex,
          children: const [
            MaterialGallery(),
            CupertinoGallery(),
            ChronosGallery(),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onTabTapped,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.android),
              label: 'Material 3',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.apple),
              label: 'Cupertino',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.watch), label: 'Chronos'),
          ],
        ),
      ),
    );
  }
}
