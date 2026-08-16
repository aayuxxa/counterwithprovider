import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/routes/app_routes.dart';
import 'core/theme/app_themes.dart';
import 'providers/theme_provider.dart';

/// Root widget of the application.
///
/// This is intentionally the *only* place that builds [MaterialApp]. It
/// listens to [ThemeProvider] so any provider.setThemeMode()/toggleTheme()
/// call anywhere in the widget tree instantly updates the whole app.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Counter with Provider',
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: themeProvider.themeMode,
      initialRoute: AppRoutes.home,
      routes: AppRoutes.routes,
    );
  }
}
