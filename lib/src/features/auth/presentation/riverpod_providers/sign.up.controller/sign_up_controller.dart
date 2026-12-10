import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../core/dependencies_injection_container/dependency_injection.dart';

part 'sign_up_controller.g.dart';

@riverpod
class SignUpController extends _$SignUpController {
  @override
  bool build() {
    return false;
  }

  Future<UserCredential?> signUpUser({
    required String fullName,
    required String email,
    required String password,
    required String selectedRole,
  }) async {
    state = true;
    try {
      final signUpService = ref.read(signUpServiceProvider);

      final userCredential = await signUpService.signUpUser(
        fullName: fullName,
        email: email,
        password: password,
        selectedRole: selectedRole,
      );

      return userCredential;
    } on FirebaseAuthException catch (e) {
      log("FirebaseAuthException: ${e.message}");
      rethrow;
    } catch (e) {
      log("SignUp Error: $e");
      rethrow;
    } finally {
      state = false;
    }
  }
}
