import 'package:flutter/material.dart';
import 'routes.dart';

/// Main router for the application
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(body: Center(child: Text('Home'))),
        );
      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(body: Center(child: Text('Login'))),
        );
      case AppRoutes.dashboard:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Dashboard'))),
        );
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Page not found'))),
        );
    }
  }
}
