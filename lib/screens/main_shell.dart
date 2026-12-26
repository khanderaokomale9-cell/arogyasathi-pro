import 'package:flutter/material.dart';
import '../state/fitness_controller.dart';
import 'diet_screen.dart';
import 'goals_screen.dart';
import 'home_screen.dart';
import 'progress_screen.dart';
import 'workout_screen.dart';

class MainShell extends StatefulWidget {
  final FitnessController controller;
  const MainShell({super.key, required this.controller});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final s = c.strings;

    final pages = [
      HomeScreen(controller: c, onNavigateTab: (i) => setState(() => _index = i)),
      WorkoutScreen(controller: c),
      DietScreen(controller: c),
      ProgressScreen(controller: c),
      GoalsScreen(controller: c),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.appTitle, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            Text(s.appSubtitle, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => c.setLanguage(c.lang == 'mr' ? 'hi' : 'mr'),
            child: Text(c.lang == 'mr' ? 'हिंदी' : 'मराठी', style: const TextStyle(fontWeight: FontWeight.w800)),
          ),
        ],
      ),
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFD1FAE5),
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined), selectedIcon: const Icon(Icons.home_rounded), label: s.navHome),
          NavigationDestination(icon: const Icon(Icons.fitness_center_outlined), selectedIcon: const Icon(Icons.fitness_center_rounded), label: s.navWorkout),
          NavigationDestination(icon: const Icon(Icons.restaurant_outlined), selectedIcon: const Icon(Icons.restaurant_rounded), label: s.navDiet),
          NavigationDestination(icon: const Icon(Icons.bar_chart_outlined), selectedIcon: const Icon(Icons.bar_chart_rounded), label: s.navProgress),
          NavigationDestination(icon: const Icon(Icons.tune_outlined), selectedIcon: const Icon(Icons.tune_rounded), label: s.navGoals),
        ],
      ),
    );
  }
}
