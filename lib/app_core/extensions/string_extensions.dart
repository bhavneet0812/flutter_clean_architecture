/// String extensions
extension StringExtensions on String {
  bool get isEmpty => this.isEmpty;

  bool get isNotEmpty => this.isNotEmpty;

  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  String capitalizeAll() {
    return split(' ').map((word) => word.capitalize()).join(' ');
  }

  bool isValidEmail() {
    return RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(this);
  }

  bool isValidPhoneNumber() {
    return RegExp(r'^\d{10}$').hasMatch(replaceAll(RegExp(r'\D'), ''));
  }

  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength - suffix.length)}$suffix';
  }

  bool contains(String other, {bool caseSensitive = true}) {
    if (caseSensitive) {
      return this.contains(other);
    }
    return toLowerCase().contains(other.toLowerCase());
  }
}
