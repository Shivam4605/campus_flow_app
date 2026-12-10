import 'package:firebase_auth/firebase_auth.dart';

abstract  class LoginService {
  Future<UserCredential?> loginUser({
    required String email,
    required String password,
    required String selectedRole,
  });

  Future<Map<String, dynamic>?> fetchUserProfile(String uid);
}
