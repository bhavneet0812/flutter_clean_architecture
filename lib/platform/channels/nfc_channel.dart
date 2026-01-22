import 'package:flutter/services.dart';

/// Platform channels for NFC
class NFCChannel {
  static const platform = MethodChannel('com.example.app/nfc');

  static Future<String> readNFC() async {
    try {
      final String result = await platform.invokeMethod('readNFC');
      return result;
    } catch (e) {
      return 'Failed to read NFC: $e';
    }
  }
}
