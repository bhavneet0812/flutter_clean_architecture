import 'package:flutter/material.dart';

/// QR home page
class QrHomePage extends StatelessWidget {
  const QrHomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QR Codes')),
      body: const Center(child: Text('QR Code Management')),
    );
  }
}
