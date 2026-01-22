import 'package:flutter/services.dart';

/// Platform channel for device info
class DeviceInfoChannel {
  static const platform = MethodChannel('com.example.app/device_info');

  static Future<String> getDeviceInfo() async {
    try {
      final String result = await platform.invokeMethod('getDeviceInfo');
      return result;
    } catch (e) {
      return 'Failed to get device info: $e';
    }
  }
}
