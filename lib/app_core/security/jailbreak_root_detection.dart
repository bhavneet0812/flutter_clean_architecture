import 'dart:io';
import 'package:root_check/root_check.dart';

/// Jailbreak and root detection service
class JailbreakRootDetection {
  static Future<bool> isDeviceRooted() async {
    if (Platform.isAndroid) {
      return await RootCheck.isRooted ?? false;
    } else if (Platform.isIOS) {
      // iOS jailbreak detection
      return await _isIOSJailbroken();
    }
    return false;
  }

  static Future<bool> _isIOSJailbroken() async {
    // Implement iOS jailbreak detection
    return false;
  }

  static Future<bool> canExecuteSystemCommands() async {
    if (Platform.isAndroid) {
      try {
        return await RootCheck.isRooted ?? false;
      } catch (e) {
        return true; // Device might be rooted if we can't check
      }
    }
    return false;
  }
}
