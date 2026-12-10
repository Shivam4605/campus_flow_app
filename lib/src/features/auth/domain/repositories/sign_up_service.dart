import 'package:firebase_auth/firebase_auth.dart';

abstract class SignUpService {
  Future<UserCredential?> signUpUser({
    required String fullName,
    required String email,
    required String password,
    required String selectedRole,
  });
}
