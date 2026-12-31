import 'package:flutter/material.dart';

/// Shared scaffold wrapper used by feature screens.
///
/// Provides a consistent app bar and body layout across the app. Features
/// can extend or replace this as they grow.
class AppScaffold extends StatelessWidget {
  const AppScaffold({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: child,
    );
  }
}
