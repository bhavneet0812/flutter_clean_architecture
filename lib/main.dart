import 'package:flutter/material.dart';
import 'app.dart';
import 'bootstrap.dart';
import 'flavors/flavor_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Configure the flavor
  final flavorConfig = FlavorConfig(flavor: Flavor.dev);

  await bootstrap();

  runApp(const MyApp());
}
