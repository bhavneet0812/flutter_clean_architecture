import 'package:flutter/material.dart';
import 'app_core/di/injection.dart';
import 'integrations/firebase/firebase_init.dart';

/// Initialize all dependencies and services
Future<void> bootstrap() async {
  // Initialize dependency injection
  await setupDependencies();

  // Initialize Firebase
  await FirebaseInit.initialize();

  // Add other initialization logic here
  debugPrint('Bootstrap completed successfully');
}
