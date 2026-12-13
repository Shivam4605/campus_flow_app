import 'package:compus_flow_app/src/app/routes/route_name.dart';
import 'package:compus_flow_app/src/features/auth/presentation/screens/login/login_screen.dart';
import 'package:compus_flow_app/src/features/auth/presentation/screens/sign.up/signup_screen.dart';
import 'package:compus_flow_app/src/features/auth/presentation/screens/welcome/onboarding_screen.dart';
import 'package:compus_flow_app/src/features/auth/presentation/screens/welcome/role_select_screen.dart';
import 'package:compus_flow_app/src/features/auth/presentation/screens/welcome/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/student/presentation/screens/complaint_register_screen/complaint_register_screens.dart';
import '../../features/student/presentation/screens/events_management_screen/event_screen.dart';
import '../../features/student/presentation/screens/notices_screen/notices_management_screen.dart';
import '../../features/student/presentation/screens/student_home_screen/student_bottom_nav.dart';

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
      name: RouteName.splashScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const SplashScreen(),
        );
      },
    ),

    GoRoute(
      path: '/student/home/screen',
      name: RouteName.studentHomeScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const StudentBottomNav(),
        );
      },
    ),

    GoRoute(
      path: '/onboarding/screen',
      name: RouteName.onboardingScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const OnboardingScreen(),
        );
      },
    ),

    GoRoute(
      path: '/role/select/screen',
      name: RouteName.roleSelectScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const RoleSelectScreen(),
        );
      },
    ),

    GoRoute(
      path: '/login/screen',
      name: RouteName.loginScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const LoginScreen(),
        );
      },
    ),

    GoRoute(
      path: '/signUp/screen',
      name: RouteName.signUpScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const SignUpScreen(),
        );
      },
    ),

    GoRoute(
      path: '/complaints/screen',
      name: RouteName.complaintsScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const ComplaintsScreen(),
        );
      },
    ),

    GoRoute(
      path: '/notice/screen',
      name: RouteName.noticesScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const NoticesScreen(),
        );
      },
    ),

    GoRoute(
      path: '/event/screen',
      name: RouteName.eventScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const EventsScreen(),
        );
      },
    ),
  ],
);
