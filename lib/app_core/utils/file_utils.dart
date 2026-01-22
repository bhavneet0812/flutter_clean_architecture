import 'dart:io';

/// File utility functions
class FileUtils {
  static String getFileExtension(String filePath) {
    return filePath.split('.').last;
  }

  static String getFileName(String filePath) {
    return filePath.split('/').last;
  }

  static String getFileNameWithoutExtension(String filePath) {
    final fileName = getFileName(filePath);
    return fileName.substring(0, fileName.lastIndexOf('.'));
  }

  static Future<bool> fileExists(String filePath) async {
    return File(filePath).exists();
  }

  static Future<int> getFileSize(String filePath) async {
    final file = File(filePath);
    return file.length();
  }

  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(2)} KB';
    if (bytes < 1024 * 1024 * 1024)
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
  }
}
