import 'package:flutter/material.dart';

/// OTP page
class OtpPage extends StatefulWidget {
  const OtpPage({Key? key}) : super(key: key);

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('OTP Verification')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('OTP Verification Page'),
        ),
      ),
    );
  }
}
