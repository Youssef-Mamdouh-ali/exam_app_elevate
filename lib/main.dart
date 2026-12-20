import 'package:exam_app_elevate/core/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import 'configure/di/app_environment.dart';
import 'configure/di/di.dart';
import 'core/constants/app_strings/app_keys.dart';
import 'core/theme/app_theme.dart';
import 'features/result/data/adapters/attempt_answer_adapter.dart';
import 'features/result/data/adapters/attempt_question_adapter.dart';
import 'features/result/data/adapters/exam_attempt_adapter.dart';
import 'features/result/data/models/exam_attempt_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(AttemptAnswerAdapter());
  Hive.registerAdapter(AttemptQuestionAdapter());
  Hive.registerAdapter(ExamAttemptAdapter());
  await Hive.openBox<ExamAttemptModel>(AppKeys.attemptsBox);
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
