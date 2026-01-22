import 'package:get_it/get_it.dart';
import 'modules/core_module.dart';
import 'modules/network_module.dart';
import 'modules/storage_module.dart';
import 'modules/analytics_module.dart';
import 'modules/feature_modules.dart';

final getIt = GetIt.instance;

/// Setup all dependency injections
Future<void> setupDependencies() async {
  // Register core services
  await CoreModule.setup(getIt);

  // Register network services
  await NetworkModule.setup(getIt);

  // Register storage services
  await StorageModule.setup(getIt);

  // Register analytics services
  await AnalyticsModule.setup(getIt);

  // Register feature modules
  await FeatureModules.setup(getIt);
}
