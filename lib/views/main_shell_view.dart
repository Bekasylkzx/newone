import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_view.dart';
import 'stats_view.dart';
import '../viewmodels/settings_view_model.dart';

class MainShellView extends StatefulWidget {
  const MainShellView({super.key});

  @override
  State<MainShellView> createState() => _MainShellViewState();
}

class _MainShellViewState extends State<MainShellView> {
  int _currentIndex = 0;

  final _pages = const [
    HomeView(),
    StatsView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsViewModel>(
      builder: (context, settingsVm, _) {
        final isDark = settingsVm.isDarkMode;

        return Scaffold(
          appBar: AppBar(
            title: const Text('TaskFlow'),
            actions: [
              IconButton(
                tooltip: 'Toggle theme',
                icon: Icon(
                  isDark
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                ),
                onPressed: () {
                  settingsVm.toggleDarkMode();
                },
              ),
            ],
          ),
          body: _pages[_currentIndex],
          bottomNavigationBar: NavigationBar(
            selectedIndex: _currentIndex,
            onDestinationSelected: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.checklist_outlined),
                label: 'Tasks',
              ),
              NavigationDestination(
                icon: Icon(Icons.insights_outlined),
                label: 'Stats',
              ),
            ],
          ),
        );
      },
    );
  }
}

