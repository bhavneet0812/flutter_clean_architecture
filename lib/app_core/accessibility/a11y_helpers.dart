import 'package:flutter/material.dart';

/// Accessibility helpers for implementing accessible UI
class A11yHelpers {
  /// Creates a semantically labeled widget
  static Widget semantic({
    required Widget child,
    required String label,
    String? hint,
    VoidCallback? onTap,
    bool enabled = true,
  }) {
    return Semantics(
      label: label,
      hint: hint,
      enabled: enabled,
      onTap: onTap,
      child: child,
    );
  }

  /// Creates a button with accessibility support
  static Widget accessibleButton({
    required String label,
    required VoidCallback onPressed,
    Widget? icon,
  }) {
    return Semantics(
      button: true,
      onTap: onPressed,
      label: label,
      child: IconButton(
        icon: icon ?? const Icon(Icons.touch_app),
        onPressed: onPressed,
        tooltip: label,
      ),
    );
  }

  /// Creates an accessible text field
  static Widget accessibleTextField({
    required String label,
    TextEditingController? controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Semantics(
      label: label,
      textField: true,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          helperText: 'Enter your $label',
        ),
      ),
    );
  }

  /// Sets minimum touch target size for accessibility
  static Widget expandedTouchTarget({
    required Widget child,
    double minSize = 48.0,
  }) {
    return SizedBox(
      width: minSize,
      height: minSize,
      child: Align(child: child),
    );
  }
}
