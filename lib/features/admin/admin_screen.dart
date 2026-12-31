import 'package:flutter/material.dart';

/// Admin moderation: users, categories, reports, moderation and audit trails.
class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Admin — users, categories, reports, moderation')),
    );
  }
}
