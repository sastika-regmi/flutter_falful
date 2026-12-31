import 'package:flutter/material.dart';

/// Buyer features: browse batches/auctions, place bids, purchase history.
class BuyerScreen extends StatelessWidget {
  const BuyerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Buyer — browse, bids, purchase history')),
    );
  }
}
