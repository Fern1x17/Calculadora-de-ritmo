import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_theme.dart';
import '../l10n/app_strings.dart';
import '../providers/settings_provider.dart';
import 'settings_screen.dart';
import 'tabs/pace_to_speed_screen.dart';
import 'tabs/pace_to_time_screen.dart';
import 'tabs/speed_to_pace_screen.dart';
import 'tabs/time_to_pace_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  static const _screens = [
    TimeToPaceScreen(),
    PaceToTimeScreen(),
    SpeedToPaceScreen(),
    PaceToSpeedScreen(),
  ];

  void _openSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SettingsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final AppStrings s = settings.strings;

    final titles = [
      s.titleTimeToPace,
      s.titlePaceToTime,
      s.titleSpeedToPace,
      s.titlePaceToSpeed,
    ];

    final navLabels = [
      s.navTimeToPace,
      s.navPaceToTime,
      s.navSpeedToPace,
      s.navPaceToSpeed,
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_currentIndex]),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: s.titleSettings,
            onPressed: _openSettings,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: context.colorDivider),
        ),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: _BottomNav(
        currentIndex: _currentIndex,
        labels: navLabels,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final List<String> labels;
  final ValueChanged<int> onTap;

  const _BottomNav({
    required this.currentIndex,
    required this.labels,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorSurface,
        border: Border(top: BorderSide(color: context.colorDivider)),
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        backgroundColor: Colors.transparent,
        elevation: 0,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.timer_outlined),
            activeIcon: const Icon(Icons.timer_rounded),
            label: labels[0],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.speed_outlined),
            activeIcon: const Icon(Icons.speed_rounded),
            label: labels[1],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.directions_run_outlined),
            activeIcon: const Icon(Icons.directions_run_rounded),
            label: labels[2],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.swap_horiz_outlined),
            activeIcon: const Icon(Icons.swap_horiz_rounded),
            label: labels[3],
          ),
        ],
      ),
    );
  }
}
