import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cupertino_symbols/flutter_cupertino_symbols.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'core/utils/platform_utils.dart';
import 'features/drivers/drivers_screen.dart';
import 'features/races/races_screen.dart';
import 'features/standings/standings_screen.dart';

void main() {
  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'F1 Hub',
      debugShowCheckedModeBanner: false,
      theme: isIOS ? AppTheme.lightIOS : AppTheme.light,
      darkTheme: isIOS ? AppTheme.darkIOS : AppTheme.dark,
      home: const MainTabView(),
    );
  }
}

class MainTabView extends StatelessWidget {
  const MainTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return isIOS ? const _CupertinoShell() : const _MaterialShell();
  }
}

// ─── iOS shell ────────────────────────────────────────────────────────────────

class _CupertinoShell extends StatelessWidget {
  const _CupertinoShell();

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        activeColor: f1Red,
        iconSize: 24,
        // SFSymbols are static final — list cannot be const
        items: [
          BottomNavigationBarItem(
            icon: Icon(SFSymbols.steeringwheel),
            activeIcon: Icon(SFSymbols.steeringwheel),
            label: 'Drivers',
          ),
          BottomNavigationBarItem(
            icon: Icon(SFSymbols.flag_pattern_checkered),
            activeIcon: Icon(SFSymbols.flag_pattern_checkered),
            label: 'Races',
          ),
          BottomNavigationBarItem(
            icon: Icon(SFSymbols.trophy_fill),
            activeIcon: Icon(SFSymbols.trophy_fill),
            label: 'Standings',
          ),
        ],
      ),
      tabBuilder: (context, index) {
        return CupertinoTabView(
          builder: (_) => switch (index) {
            0 => const DriversScreen(),
            1 => const RacesScreen(),
            2 => const StandingsScreen(),
            _ => const SizedBox.shrink(),
          },
        );
      },
    );
  }
}

// ─── Android shell ────────────────────────────────────────────────────────────

class _MaterialShell extends StatefulWidget {
  const _MaterialShell();

  @override
  State<_MaterialShell> createState() => _MaterialShellState();
}

class _MaterialShellState extends State<_MaterialShell> {
  int _selectedIndex = 0;

  static const _screens = [
    DriversScreen(),
    RacesScreen(),
    StandingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.sports_motorsports_outlined),
            selectedIcon: Icon(Icons.sports_motorsports),
            label: 'Drivers',
          ),
          NavigationDestination(
            icon: Icon(Icons.sports_score_outlined),
            selectedIcon: Icon(Icons.sports_score),
            label: 'Races',
          ),
          NavigationDestination(
            icon: Icon(Icons.emoji_events_outlined),
            selectedIcon: Icon(Icons.emoji_events),
            label: 'Standings',
          ),
        ],
      ),
    );
  }
}
