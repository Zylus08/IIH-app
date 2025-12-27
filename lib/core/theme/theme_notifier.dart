import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeNotifier extends ValueNotifier<ThemeMode> {
  static const _key = 'theme_mode';

  ThemeNotifier() : super(ThemeMode.system) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final mode = prefs.getString(_key);

    switch (mode) {
      case 'light':
        value = ThemeMode.light;
        break;
      case 'dark':
        value = ThemeMode.dark;
        break;
      case 'system':
      default:
        value = ThemeMode.system;
    }
  }

  Future<void> toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    if (value == ThemeMode.light) {
      value = ThemeMode.dark;
      await prefs.setString(_key, 'dark');
    } else {
      value = ThemeMode.light;
      await prefs.setString(_key, 'light');
    }
  }

  Future<void> setTheme(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    value = mode;
    await prefs.setString(_key, mode.name);
  }

  String get currentMode =>
      value == ThemeMode.light ? 'light' : value == ThemeMode.dark ? 'dark' : 'system';
}
