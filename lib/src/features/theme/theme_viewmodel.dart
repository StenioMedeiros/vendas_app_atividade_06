import 'package:flutter/material.dart';

/// Mantém em memória a preferência de tema durante a execução do aplicativo.
class ThemeViewModel extends ChangeNotifier {
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  void setDarkMode(bool isDarkMode) {
    if (_isDarkMode == isDarkMode) return;

    _isDarkMode = isDarkMode;
    notifyListeners();
  }

  void toggleTheme() => setDarkMode(!_isDarkMode);
}
