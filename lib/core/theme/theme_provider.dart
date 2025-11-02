import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeProvider() {
    loadThemeFromPrefs();
  }

  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  ThemeMode get themeMode {
    if (_isDarkMode) {
      return ThemeMode.dark;
    } else if (!_isDarkMode) {
      return ThemeMode.light;
    }
    return ThemeMode.system;
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    saveThemeToPrefs();
    notifyListeners();
  }

  Future<void> loadThemeFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    notifyListeners();
  }

  Future<void> saveThemeToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('isDarkMode', _isDarkMode);
  }
}
