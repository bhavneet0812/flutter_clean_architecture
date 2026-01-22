/// Localization service for multi-language support
class L10n {
  static const String supportedLocalesPath = 'assets/translations';

  static String getString(String key, [Map<String, String>? replacements]) {
    // Implement string retrieval logic
    return key;
  }

  static String getPluralString(
    String key,
    int count, [
    Map<String, String>? replacements,
  ]) {
    // Implement plural string logic
    return key;
  }
}
