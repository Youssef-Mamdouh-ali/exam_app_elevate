import 'package:exam_app_elevate/core/router/app_routes.dart';
import 'package:exam_app_elevate/features/auth/presentation/forget_password/views/forget_password_view.dart';
import 'package:exam_app_elevate/features/auth/presentation/forget_password/views/reset_password_view.dart';
import 'package:exam_app_elevate/features/auth/presentation/forget_password/views/verify_code_view.dart';
import 'package:exam_app_elevate/features/auth/presentation/login/views/login_view.dart';
import 'package:exam_app_elevate/features/auth/presentation/register/views/register_view.dart';
import 'package:exam_app_elevate/features/exam/data/models/exam_questions_args.dart';
import 'package:exam_app_elevate/features/exam/data/models/start_exam_args.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/subject_entity.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/views/exam_questions_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_score/models/exam_score_args.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_score/views/exam_score_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/explore/views/explore_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/start_exam/views/start_exam_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/subject_exams/views/subject_exams_view.dart';
import 'package:exam_app_elevate/features/profile/presentation/views/change_password_view.dart';
import 'package:exam_app_elevate/features/profile/presentation/views/edit_profile_view.dart';
import 'package:exam_app_elevate/features/result/presentation/answers/views/answers_view.dart';
import 'package:exam_app_elevate/features/result/presentation/results_list/views/results_view.dart';
import 'package:exam_app_elevate/features/splash/presentation/views/splash_view.dart';
import 'package:exam_app_elevate/layout_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginView(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterView(),
      ),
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

      // Splash and login still navigate to /home: send them to the Explore tab.
      GoRoute(path: AppRoutes.home, redirect: (_, _) => AppRoutes.explore),

      GoRoute(
        path: AppRoutes.changePassword,
        builder: (context, state) => const ChangePasswordView(),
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
        builder: (context, state) =>
            StartExamView(args: state.extra as StartExamArgs),
      ),
      GoRoute(
        path: AppRoutes.exam,
        builder: (context, state) =>
            ExamQuestionsView(args: state.extra as ExamQuestionsArgs),
      ),
      GoRoute(
        path: AppRoutes.examScore,
        builder: (context, state) =>
            ExamScoreView(args: state.extra as ExamScoreArgs),
      ),
      GoRoute(
        path: AppRoutes.answers,
        builder: (context, state) =>
            AnswersView(attemptId: state.extra as String),
      ),

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            LayoutView(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.explore,
                builder: (context, state) => const ExploreView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.result,
                builder: (context, state) => const ResultsView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const EditProfileView(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
