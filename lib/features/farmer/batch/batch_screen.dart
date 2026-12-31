import 'package:flutter/material.dart';

/// Fruit batch inventory: grade, quantity, unit, harvest season/date,
/// storage condition and expiry/shelf life.
class BatchScreen extends StatelessWidget {
  const BatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Batch inventory')),
    );
  }
}
