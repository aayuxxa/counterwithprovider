import 'package:flutter/material.dart';

/// Manages the app-wide theme (light / dark / system) and notifies all
/// listening widgets whenever the theme changes.
///
/// Any screen in the app can read or change the theme via:
///   context.watch<ThemeProvider>()   // rebuilds when theme changes
///   context.read<ThemeProvider>()    // one-off access, e.g. inside onTap
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode {
    if (_themeMode == ThemeMode.system) {
      final brightness =
          WidgetsBinding.instance.platformDispatcher.platformBrightness;
      return brightness == Brightness.dark;
    }
    return _themeMode == ThemeMode.dark;
  }

  /// Sets an explicit theme mode (light, dark, or system).
  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  /// Convenience toggle between light and dark mode.
  void toggleTheme() {
    _themeMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}
