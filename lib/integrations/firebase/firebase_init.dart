import 'package:firebase_core/firebase_core.dart';

/// Firebase initialization service
class FirebaseInit {
  static Future<void> initialize() async {
    try {
      await Firebase.initializeApp();
      print('Firebase initialized successfully');
    } catch (e) {
      print('Firebase initialization error: $e');
    }
  }
}
