import 'package:flutter/material.dart';

import '../../screens/home/home_screen.dart';
import '../../screens/settings/settings_screen.dart';

/// Central registry of every named route in the app.
///
/// To add a new screen: create it under lib/screens/<feature>/, then add
/// one line here. Nothing else in the app needs to change.
class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String settings = '/settings';

  static Map<String, WidgetBuilder> routes = {
    home: (context) => const HomeScreen(),
    settings: (context) => const SettingsScreen(),
  };
}
