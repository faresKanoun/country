import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  // Utiliser ThemeMode.system ou ThemeMode.light/dark comme état initial
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  void toggleTheme() {
    // Simple basculement entre clair et sombre
    _themeMode = _themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
    notifyListeners();
  }
}
