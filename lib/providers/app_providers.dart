import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'counter_provider.dart';
import 'theme_provider.dart';

/// Central place to register every provider used by the app.
///
/// To add a new global provider (e.g. AuthProvider, UserProvider,
/// SettingsProvider), just add another entry to the `providers` list below.
/// Nothing outside this file needs to change, which is what keeps the
/// architecture scalable as the app grows.
class AppProviders extends StatelessWidget {
  final Widget child;

  const AppProviders({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeProvider>(create: (_) => ThemeProvider()),
        ChangeNotifierProvider<CounterProvider>(
          create: (_) => CounterProvider(),
        ),
        // Add future providers here, e.g.:
        // ChangeNotifierProvider<UserProvider>(create: (_) => UserProvider()),
      ],
      child: child,
    );
  }
}
