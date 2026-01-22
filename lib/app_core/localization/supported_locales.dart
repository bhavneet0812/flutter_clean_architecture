import 'package:flutter/material.dart';

/// Supported locales for the application
class SupportedLocales {
  static const List<Locale> supported = [
    Locale('en', 'US'),
    Locale('hi', 'IN'),
  ];

  static const Locale defaultLocale = Locale('en', 'US');

  static bool isSupported(Locale locale) {
    return supported.contains(locale);
  }
}
