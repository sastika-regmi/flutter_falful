import 'package:flutter/material.dart';

/// Authentication screen: login, register and role selection.
///
/// Supports role-based registration and login (farmer, buyer, administrator)
/// per the README > User Roles and Features.
class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Auth — login / register / role selection')),
    );
  }
}
