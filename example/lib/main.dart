import 'package:flutter/material.dart';
import 'm3_gallery.dart';
import 'chronos_gallery.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: GalleryApp(),
    );
  }
}

class GalleryApp extends StatefulWidget {
  const GalleryApp({super.key});

  @override
  State<GalleryApp> createState() => _GalleryAppState();
}

class _GalleryAppState extends State<GalleryApp> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const M3Gallery(),
    const ChronosGallery(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.color_lens),
            label: 'Material 3',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.science),
            label: 'Chronos',
          ),
        ],
      ),
    );
  }
}
