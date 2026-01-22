import 'package:flutter/material.dart';

/// BuildContext extensions
extension ContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);

  TextTheme get textTheme => theme.textTheme;

  ColorScheme get colorScheme => theme.colorScheme;

  MediaQueryData get mediaQuery => MediaQuery.of(this);

  Size get screenSize => mediaQuery.size;

  double get screenWidth => screenSize.width;

  double get screenHeight => screenSize.height;

  bool get isPortrait => mediaQuery.orientation == Orientation.portrait;

  bool get isLandscape => mediaQuery.orientation == Orientation.landscape;

  EdgeInsets get viewInsets => mediaQuery.viewInsets;

  double get bottomPadding => viewInsets.bottom;

  bool get isDarkMode => theme.brightness == Brightness.dark;
}
