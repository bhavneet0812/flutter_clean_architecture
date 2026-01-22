import 'package:flutter/material.dart';

/// Widget extensions
extension WidgetExtensions on Widget {
  /// Wraps the widget with Padding
  Widget withPadding(EdgeInsets padding) =>
      Padding(padding: padding, child: this);

  /// Wraps the widget with Expanded
  Widget expanded() => Expanded(child: this);

  /// Wraps the widget with Center
  Widget centered() => Center(child: this);

  /// Wraps the widget with SingleChildScrollView
  Widget scrollable() => SingleChildScrollView(child: this);

  /// Wraps the widget with GestureDetector
  Widget onTap(VoidCallback onTap) =>
      GestureDetector(onTap: onTap, child: this);

  /// Wraps the widget with SizedBox
  Widget sized({double? width, double? height}) {
    return SizedBox(width: width, height: height, child: this);
  }

  /// Wraps the widget with Container
  Widget withContainer({
    Color? color,
    EdgeInsets? padding,
    EdgeInsets? margin,
    double? width,
    double? height,
    BoxDecoration? decoration,
  }) {
    return Container(
      color: color,
      padding: padding,
      margin: margin,
      width: width,
      height: height,
      decoration: decoration,
      child: this,
    );
  }
}
