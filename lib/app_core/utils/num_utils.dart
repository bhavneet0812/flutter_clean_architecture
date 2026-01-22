/// Number utility functions
class NumUtils {
  static String formatCurrency(num amount, {String symbol = '₹'}) {
    return '$symbol${amount.toStringAsFixed(2)}';
  }

  static String formatNumber(num number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    }
    return number.toString();
  }

  static bool isValidPhoneNumber(String phoneNumber) {
    return phoneNumber.replaceAll(RegExp(r'\D'), '').length >= 10;
  }

  static String formatPercentage(num percentage) {
    return '${percentage.toStringAsFixed(1)}%';
  }
}
