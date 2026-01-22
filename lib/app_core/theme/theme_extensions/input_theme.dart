import 'package:flutter/material.dart';

/// Input theme extension for custom theming
class InputTheme extends ThemeExtension<InputTheme> {
  final Color borderColor;
  final Color focusedBorderColor;
  final Color errorBorderColor;
  final Color hintColor;
  final double borderRadius;

  InputTheme({
    required this.borderColor,
    required this.focusedBorderColor,
    required this.errorBorderColor,
    required this.hintColor,
    this.borderRadius = 8.0,
  });

  @override
  ThemeExtension<InputTheme> copyWith({
    Color? borderColor,
    Color? focusedBorderColor,
    Color? errorBorderColor,
    Color? hintColor,
    double? borderRadius,
  }) {
    return InputTheme(
      borderColor: borderColor ?? this.borderColor,
      focusedBorderColor: focusedBorderColor ?? this.focusedBorderColor,
      errorBorderColor: errorBorderColor ?? this.errorBorderColor,
      hintColor: hintColor ?? this.hintColor,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  @override
  ThemeExtension<InputTheme> lerp(ThemeExtension<InputTheme>? other, double t) {
    if (other is! InputTheme) return this;
    return InputTheme(
      borderColor: Color.lerp(borderColor, other.borderColor, t) ?? borderColor,
      focusedBorderColor:
          Color.lerp(focusedBorderColor, other.focusedBorderColor, t) ??
          focusedBorderColor,
      errorBorderColor:
          Color.lerp(errorBorderColor, other.errorBorderColor, t) ??
          errorBorderColor,
      hintColor: Color.lerp(hintColor, other.hintColor, t) ?? hintColor,
      borderRadius: borderRadius + (other.borderRadius - borderRadius) * t,
    );
  }
}
