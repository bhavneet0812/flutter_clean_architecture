import 'package:flutter/material.dart';

/// Shadow styles for the application
class AppShadows {
  static const BoxShadow elevationOne = BoxShadow(
    color: Color(0x0A000000),
    blurRadius: 3,
    offset: Offset(0, 1),
  );

  static const BoxShadow elevationTwo = BoxShadow(
    color: Color(0x0F000000),
    blurRadius: 8,
    offset: Offset(0, 2),
  );

  static const BoxShadow elevationThree = BoxShadow(
    color: Color(0x14000000),
    blurRadius: 16,
    offset: Offset(0, 4),
  );

  static const BoxShadow elevationFour = BoxShadow(
    color: Color(0x19000000),
    blurRadius: 28,
    offset: Offset(0, 8),
  );

  static const List<BoxShadow> card = [elevationOne];
  static const List<BoxShadow> hover = [elevationTwo];
  static const List<BoxShadow> pressed = [elevationThree];
  static const List<BoxShadow> modal = [elevationFour];
}
