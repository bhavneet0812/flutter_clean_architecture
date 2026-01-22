enum Flavor { dev, staging, prod }

class FlavorConfig {
  static late FlavorConfig _instance;

  final Flavor flavor;

  FlavorConfig({required this.flavor});

  static FlavorConfig get instance => _instance;

  static void setFlavorConfig(FlavorConfig config) {
    _instance = config;
  }

  bool get isProduction => flavor == Flavor.prod;
  bool get isStaging => flavor == Flavor.staging;
  bool get isDevelopment => flavor == Flavor.dev;

  @override
  String toString() => flavor.toString();
}
