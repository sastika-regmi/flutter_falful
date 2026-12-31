import 'package:flutter/material.dart';
import 'package:flutter_falful/core/config/app_config.dart';
import 'package:flutter_falful/core/theme/app_theme.dart';

/// Root widget of the app: MaterialApp, theme and router.
///
/// Routes are registered here (go_router is the suggested router per the
/// README). Each feature owns its own screens and registers them as the
/// feature is built out.
class FalfulApp extends StatelessWidget {
  const FalfulApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      // initialRoute: AppRoutes.login,
      // onGenerateRoute: AppRoutes.onGenerateRoute,
      home: const Scaffold(
        body: Center(
          child: Text('Falful Bebashaye — app shell'),
        ),
      ),
    );
  }
}
