import 'package:flutter/material.dart';

/// Explainable production recommendations: advice + explanation + feedback.
///
/// Combines expert rule-based advice and the KNN predictive model, with
/// farmer feedback (accept / override / comment).
class RecommendationScreen extends StatelessWidget {
  const RecommendationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Recommendation — advice + explanation + feedback')),
    );
  }
}
