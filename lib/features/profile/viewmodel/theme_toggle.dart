import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/main.dart'; // where themeNotifier is defined

class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentMode, _) {
        return IconButton(
          tooltip: 'Toggle Theme',
          icon: Icon(
            currentMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode,
            size: 30,
          ),
          onPressed: () {
            themeNotifier.toggleTheme(); 
          },
        );
      },
    );
  }
}
