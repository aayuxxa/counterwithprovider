import 'package:flutter/material.dart';

/// Central place for the app's light & dark ThemeData.
///
/// Keeping theme definitions separate from ThemeProvider means the
/// provider only holds *state* (which mode is active) while this file
/// holds the actual *styling* — easy to extend with custom colors,
/// text themes, component themes, etc. as the app grows.
class AppThemes {
  AppThemes._();

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorSchemeSeed: Colors.blue,
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorSchemeSeed: Colors.blue,
  );
}
