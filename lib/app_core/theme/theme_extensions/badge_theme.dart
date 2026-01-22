import 'package:flutter/material.dart';

/// Badge theme extension for custom theming
class BadgeTheme extends ThemeExtension<BadgeTheme> {
  final Color backgroundColor;
  final Color textColor;
  final double borderRadius;

  BadgeTheme({
    required this.backgroundColor,
    required this.textColor,
    this.borderRadius = 8.0,
  });

  @override
  ThemeExtension<BadgeTheme> copyWith({
    Color? backgroundColor,
    Color? textColor,
    double? borderRadius,
  }) {
    return BadgeTheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      textColor: textColor ?? this.textColor,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  @override
  ThemeExtension<BadgeTheme> lerp(ThemeExtension<BadgeTheme>? other, double t) {
    if (other is! BadgeTheme) return this;
    return BadgeTheme(
      backgroundColor:
          Color.lerp(backgroundColor, other.backgroundColor, t) ??
          backgroundColor,
      textColor: Color.lerp(textColor, other.textColor, t) ?? textColor,
      borderRadius: borderRadius + (other.borderRadius - borderRadius) * t,
    );
  }
}
