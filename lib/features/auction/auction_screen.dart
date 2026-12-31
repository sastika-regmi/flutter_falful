import 'package:flutter/material.dart';

/// Timed English-style auctions: list, detail, create and bidding.
///
/// Auction integrity (reserve price, increment, no self-bidding, no late
/// bids) is enforced in the database (see README > Auction Rules).
class AuctionScreen extends StatelessWidget {
  const AuctionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Auctions — list, detail, create, bidding')),
    );
  }
}
