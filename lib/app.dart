import 'package:flutter/material.dart';
import 'app_core/routing/app_router.dart';
import 'app_core/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Clean Architecture App',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        onGenerateRoute: AppRouter.generateRoute,
        home: const Scaffold(
          body: Center(child: Text('Clean Architecture Demo App')),
        ),
      );
}
