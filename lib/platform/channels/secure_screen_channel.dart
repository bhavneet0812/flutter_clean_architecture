import 'package:flutter/services.dart';

/// Platform channel for secure screen
class SecureScreenChannel {
  static const platform = MethodChannel('com.example.app/secure_screen');

  static Future<void> enableSecureScreen() async {
    try {
      await platform.invokeMethod('enableSecureScreen');
    } catch (e) {
      print('Failed to enable secure screen: $e');
    }
  }

  static Future<void> disableSecureScreen() async {
    try {
      await platform.invokeMethod('disableSecureScreen');
    } catch (e) {
      print('Failed to disable secure screen: $e');
    }
  }
}
