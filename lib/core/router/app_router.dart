import 'package:exam_app_elevate/core/router/app_routes.dart';
import 'package:exam_app_elevate/features/auth/presentation/forget_password/views/forget_password_view.dart';
import 'package:exam_app_elevate/features/auth/presentation/forget_password/views/reset_password_view.dart';
import 'package:exam_app_elevate/features/auth/presentation/forget_password/views/verify_code_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/explore/views/explore_view.dart';
import 'package:exam_app_elevate/layout_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.explore,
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
