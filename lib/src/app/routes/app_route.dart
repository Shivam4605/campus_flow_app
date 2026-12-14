import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'route_name.dart';
import 'route_path.dart';

// Authentication screens
import '../../features/auth/presentation/screens/login/login_screen.dart';
import '../../features/auth/presentation/screens/sign.up/signup_screen.dart';
import '../../features/auth/presentation/screens/welcome/onboarding_screen.dart';
import '../../features/auth/presentation/screens/welcome/role_select_screen.dart';
import '../../features/auth/presentation/screens/welcome/splash_screen.dart';

// Student screens
import '../../features/student/presentation/screens/student_home_screen/student_bottom_nav.dart';

import '../../features/student/presentation/screens/complaint_register_screen/complaint_register_screens.dart'
    as student_complaints;

import '../../features/student/presentation/screens/notices_screen/notices_management_screen.dart'
    as student_notices;

import '../../features/student/presentation/screens/events_management_screen/event_screen.dart'
    as student_events;

// Faculty screens
import '../../features/faculty/presentation/screens/faculty_home_screen/faculty_bottom_nav.dart';

import '../../features/faculty/presentation/screens/faculty_profile_screen/faculty_profile_screen.dart';

import '../../features/faculty/presentation/screens/complaint_register_screen/complaint_register_screen.dart'
    as faculty_complaints;

import '../../features/faculty/presentation/screens/notices_screen/notices_management_screen.dart'
    as faculty_notices;

import '../../features/faculty/presentation/screens/events_management_screen/event_screen.dart'
    as faculty_events;

import '../../features/faculty/presentation/screens/loss_found_screen/loss_found_screen.dart'
    as faculty_lost_found;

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
  initialLocation: RoutePath.splashScreenPath,

  routes: [
    // ==========================================
    // AUTHENTICATION AND ONBOARDING ROUTES
    // ==========================================

    GoRoute(
      path: RoutePath.splashScreenPath,
      name: RouteName.splashScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const SplashScreen(),
        );
      },
    ),

    GoRoute(
      path: RoutePath.onboardingScreenPath,
      name: RouteName.onboardingScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const OnboardingScreen(),
        );
      },
    ),

    GoRoute(
      path: RoutePath.roleSelectScreenPath,
      name: RouteName.roleSelectScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const RoleSelectScreen(),
        );
      },
    ),

    GoRoute(
      path: RoutePath.loginScreenPath,
      name: RouteName.loginScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const LoginScreen(),
        );
      },
    ),

    GoRoute(
      path: RoutePath.signUpScreenPath,
      name: RouteName.signUpScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const SignUpScreen(),
        );
      },
    ),

    // ==========================================
    // STUDENT ROUTES
    // ==========================================
    GoRoute(
      path: RoutePath.studentHomeScreenPath,
      name: RouteName.studentHomeScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const StudentBottomNav(),
        );
      },
    ),

    GoRoute(
      path: RoutePath.complaintsScreenPath,
      name: RouteName.complaintsScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const student_complaints.ComplaintsScreen(),
        );
      },
    ),

    GoRoute(
      path: RoutePath.noticesScreenPath,
      name: RouteName.noticesScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const student_notices.NoticesScreen(),
        );
      },
    ),

    GoRoute(
      path: RoutePath.eventScreenPath,
      name: RouteName.eventScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const student_events.EventsScreen(),
        );
      },
    ),

    // ==========================================
    // FACULTY ROUTES
    // ==========================================
    GoRoute(
      path: RoutePath.facultyHomeScreenPath,
      name: RouteName.facultyHomeScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const FacultyBottomNav(),
        );
      },
    ),

    GoRoute(
      path: RoutePath.facultyComplaintsScreenPath,
      name: RouteName.facultyComplaintsScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const faculty_complaints.ComplaintsScreen(),
        );
      },
    ),

    GoRoute(
      path: RoutePath.facultyNoticesScreenPath,
      name: RouteName.facultyNoticesScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const faculty_notices.NoticesScreen(),
        );
      },
    ),

    GoRoute(
      path: RoutePath.facultyEventScreenPath,
      name: RouteName.facultyEventScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const faculty_events.EventsScreen(),
        );
      },
    ),

    GoRoute(
      path: RoutePath.facultyLostFoundScreenPath,
      name: RouteName.facultyLostFoundScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const faculty_lost_found.LostFoundHubScreen(),
        );
      },
    ),

    GoRoute(
      path: RoutePath.facultyProfileScreenPath,
      name: RouteName.facultyProfileScreenName,
      pageBuilder: (context, state) {
        return AppRoute.slideFadeTransition(
          state: state,
          child: const FacultyProfileScreen(),
        );
      },
    ),
  ],
);
