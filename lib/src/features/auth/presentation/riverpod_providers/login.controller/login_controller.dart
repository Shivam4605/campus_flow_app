import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../core/dependencies_injection_container/dependency_injection.dart';
import '../welcome.controller/role_select_provider.dart';
import 'user_controller.dart';

part 'login_controller.g.dart';

@riverpod
class LoginController extends _$LoginController {
  @override
  bool build() {
    return false;
  }

  Future<bool> login({
    required String email,
    required String password,
    required WidgetRef ref,
  }) async {
    state = true;
    try {
      final loginService = ref.read(loginServiceProvider);

      final userCredential = await loginService.loginUser(
        email: email,
        password: password,
        selectedRole: ref.read(roleSelectProvider),
      );

      final user = userCredential?.user;

      if (user != null) {
        Map<String, dynamic>? userProfile = await loginService.fetchUserProfile(
          user.uid,
        );

        final String userName =
            userProfile?['fullName'] ?? user.displayName ?? '';
        final String role = userProfile?['role'] ?? 'student';

        await ref
            .read(userControllerProvider.notifier)
            .setUserControllerData(
              userName: userName,
              role: role,
              userID: user.uid,
              isLoggedIn: true,
              email: user.email ?? email,
            );

        return true;
      }
      return false;
    } on FirebaseAuthException catch (e) {
      log("Login Errors: ${e.message}");

      rethrow;
    } finally {
      state = false;
    }
  }
}
