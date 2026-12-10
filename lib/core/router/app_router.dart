import 'package:exam_app_elevate/core/router/app_routes.dart';
import 'package:exam_app_elevate/features/auth/presentation/forget_password/views/forget_password_view.dart';
import 'package:exam_app_elevate/features/auth/presentation/forget_password/views/reset_password_view.dart';
import 'package:exam_app_elevate/features/auth/presentation/forget_password/views/verify_code_view.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/subject_entity.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/views/exam_questions_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_score/views/exam_score_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/explore/views/explore_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/start_exam/views/start_exam_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/subject_exams/views/subject_exams_view.dart';
import 'package:exam_app_elevate/layout_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.exam,
    routes: [
      GoRoute(
        path: AppRoutes.forgetPassword,
        builder: (context, state) => const ForgetPasswordView(),
      ),
      GoRoute(
        path: AppRoutes.verifyCode,
        builder: (context, state) {
          final email = state.extra as String;
          return VerifyCodeView(email: email);
        },
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        builder: (context, state) {
          final email = state.extra as String;
          return ResetPasswordView(email: email);
        },
      ),
      GoRoute(
        path: AppRoutes.subjectExams,
        builder: (context, state) {
          final subject = state.extra as SubjectEntity;
          return SubjectExamsView(subject: subject);
        },
      ),
      GoRoute(
        path: AppRoutes.startExam,
        builder: (context, state) {
          final exam = state.extra as ExamEntity;
          return StartExamView(exam: exam);
        },
      ),
      GoRoute(
        path: AppRoutes.exam,
        builder: (context, state) => const ExamQuestionsView(),
      ),
      GoRoute(
        path: AppRoutes.examScore,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          final score = extra['score'] as ExamResult;

          return ExamScoreView(
            score: score,
            onShowResults: () {},
            onStartAgain: () => context.pop(true),
          );
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            LayoutView(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.explore,
                builder: (context, state) => ExploreView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.result,
                builder: (context, state) => Placeholder(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => Placeholder(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
