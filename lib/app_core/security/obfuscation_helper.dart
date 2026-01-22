import 'dart:convert';

/// Obfuscation helper for code protection
class ObfuscationHelper {
  /// Obfuscates a sensitive string
  static String obfuscate(String text) {
    // Simple base64 encoding as example
    // Use a proper obfuscation library in production
    return base64Encode(utf8.encode(text));
  }

  /// Deobfuscates an obfuscated string
  static String deobfuscate(String encodedText) {
    try {
      // Simple base64 decoding as example
      return utf8.decode(base64Decode(encodedText));
    } catch (e) {
      return '';
    }
  }

  /// Masks sensitive information (e.g., credit card)
  static String maskCreditCard(String cardNumber) {
    if (cardNumber.length < 4) return '****';
    final lastFour = cardNumber.substring(cardNumber.length - 4);
    return '**** **** **** $lastFour';
  }

  /// Masks email address
  static String maskEmail(String email) {
    if (!email.contains('@')) return '****';
    final parts = email.split('@');
    final username = parts[0];
    final domain = parts[1];

    if (username.length <= 2) {
      return '*@$domain';
    }

    final masked = username[0] +
        '*' * (username.length - 2) +
        username[username.length - 1];
    return '$masked@$domain';
  }
}

// Dummy imports for the example (replace with actual imports)
String base64Encode(List<int> bytes) => '';
List<int> base64Decode(String encoded) => [];
List<int> utf8Encode(String text) => [];
String utf8Decode(List<int> bytes) => '';
