import 'package:exam_app_elevate/core/router/app_router.dart';
import 'package:flutter/material.dart';

import 'configure/di/app_environment.dart';
import 'configure/di/di.dart';
import 'core/storage/hive_initializer.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initHive();
  configureDependencies(env: AppEnvironment.dev);

  runApp(const ExamApp());
}

class ExamApp extends StatelessWidget {
  const ExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
      routerConfig: AppRouter.router,
    );
  }
}
