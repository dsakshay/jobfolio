import 'package:flutter/material.dart';

import 'package:jobfolio/app/router.dart';
import 'package:jobfolio/app/theme.dart';

/// Root widget — configures MaterialApp with the custom theme and router.
///
/// This is the top-level widget wrapped by ProviderScope in main.dart.
/// It wires together the GoRouter (for navigation) and AppTheme (for styling).
class JobfolioApp extends StatelessWidget {
  const JobfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Jobfolio',

      // Use the custom Material 3 theme with professional blue
      theme: AppTheme.light,

      // GoRouter handles all navigation and deep linking
      routerConfig: appRouter,

      // Remove the debug banner in development builds
      debugShowCheckedModeBanner: false,
    );
  }
}
