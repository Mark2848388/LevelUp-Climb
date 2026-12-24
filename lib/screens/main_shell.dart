import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'routes_screen.dart';
import 'progress_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;
  final pages = const [HomeScreen(), RoutesScreen(), ProgressScreen(), ProfileScreen()];
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: IndexedStack(index: index, children: pages)),
    bottomNavigationBar: NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (v) => setState(() => index = v),
      backgroundColor: AppTheme.panel,
      indicatorColor: AppTheme.accent.withValues(alpha: .18),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Обзор'),
        NavigationDestination(icon: Icon(Icons.terrain_rounded), label: 'Маршруты'),
        NavigationDestination(icon: Icon(Icons.insights_rounded), label: 'Прогресс'),
        NavigationDestination(icon: Icon(Icons.person_outline_rounded), label: 'Профиль'),
      ],
    ),
  );
}
