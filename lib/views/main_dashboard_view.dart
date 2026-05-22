import 'package:flutter/material.dart';
import 'character_view.dart';
import 'spell_view.dart';

class MainDashboardView extends StatefulWidget {
  const MainDashboardView({Key? key}) : super(key: key);
  @override
  State<MainDashboardView> createState() => _MainDashboardViewState();
}

class _MainDashboardViewState extends State<MainDashboardView> {
  int _currentIndex = 0;
  
  // Perhatikan pemanggilan CharacterView dan SpellsView tanpa const
  final List<Widget> _views = [
    CharacterView(), 
    SpellsView()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _views[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Characters'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Spells'),
        ],
      ),
    );
  }
}