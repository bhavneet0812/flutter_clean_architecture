import 'package:get_it/get_it.dart';
import '../../utils/logger.dart';

/// Core module for registering core services
class CoreModule {
  static Future<void> setup(GetIt getIt) async {
    // Register logger
    getIt.registerSingleton<AppLogger>(AppLogger());
  }
}
