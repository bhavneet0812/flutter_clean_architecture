import 'package:flutter/material.dart';

/// Loyalty home page
class LoyaltyHomePage extends StatelessWidget {
  const LoyaltyHomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Loyalty Program')),
      body: const Center(child: Text('Loyalty Program')),
    );
  }
}
