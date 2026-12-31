import 'package:flutter/material.dart';

/// Order confirmation, payment status (sandbox/manual) and shipment tracking.
class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Orders — confirmation, payment, shipment')),
    );
  }
}
