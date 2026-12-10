import 'package:compus_flow_app/src/features/auth/presentation/screens/login/login_screen.dart';
import 'package:compus_flow_app/src/features/auth/presentation/screens/sign.up/signup_screen.dart';
import 'package:compus_flow_app/src/features/auth/presentation/screens/welcome/onboarding_screen.dart';
import 'package:compus_flow_app/src/features/auth/presentation/screens/welcome/role_select_screen.dart';
import 'package:compus_flow_app/src/features/auth/presentation/screens/welcome/splash_screen.dart';
import 'package:compus_flow_app/src/features/student/presentation/screens/student_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRoute {
  static CustomTransitionPage<T> slideFadeTransition<T>({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,

      transitionDuration: const Duration(milliseconds: 350),
      reverseTransitionDuration: const Duration(milliseconds: 250),

      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final fadeAnimation = animation.drive(
          CurveTween(curve: Curves.easeOut),
        );

        final slideAnimation =
            Tween<Offset>(
              begin: const Offset(0.08, 0),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.fastLinearToSlowEaseIn,
                reverseCurve: Curves.fastOutSlowIn,
              ),
            );

        return FadeTransition(
          opacity: fadeAnimation,
          child: SlideTransition(position: slideAnimation, child: child),
        );
      },
    );
  }
}

final GoRouter goRouter = GoRouter(
  initialLocation: '/splash/screen',

  routes: [
    GoRoute(
      path: '/splash/screen',
      name: 'splash_screen',
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const SplashScreen(),
        );
      },
    ),

    GoRoute(
      path: '/student/home/screen',
      name: 'student_home_screen',
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const StudentHomeScreen(),
        );
      },
    ),

    GoRoute(
      path: '/onboarding/screen',
      name: 'onboarding_screen',
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const OnboardingScreen(),
        );
      },
    ),

    GoRoute(
      path: '/role/select/screen',
      name: 'role_select_screen',
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const RoleSelectScreen(),
        );
      },
    ),

    GoRoute(
      path: '/login/screen',
      name: 'login_screen',
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const LoginScreen(),
        );
      },
    ),

    GoRoute(
      path: '/signUp/screen',
      name: 'signUp_screen',
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const SignUpScreen(),
        );
      },
    ),
  ],
);
