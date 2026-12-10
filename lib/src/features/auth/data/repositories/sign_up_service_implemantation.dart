import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/repositories/sign_up_service.dart';

class SignUpServiceImplemantation implements SignUpService {
  SignUpServiceImplemantation({
    required this._firebaseAuth,
    required this._firebaseFirestore,
  });

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firebaseFirestore;

  @override
  Future<UserCredential?> signUpUser({
    required String fullName,
    required String email,
    required String password,
    required String selectedRole,
  }) async {
    try {
      if (fullName.isNotEmpty || email.isNotEmpty || password.isNotEmpty) {
        UserCredential userCredential = await _firebaseAuth
            .createUserWithEmailAndPassword(
              email: email.trim(),
              password: password.trim(),
            );

        User? user = userCredential.user;

        if (user != null) {
          await _firebaseFirestore.collection('users').doc(user.uid).set({
            'uid': user.uid,
            'fullName': fullName.trim(),
            'email': email.trim(),
            'role': selectedRole,
            'createdAt': FieldValue.serverTimestamp(),
          });
        }

        return userCredential;
      }
    } on FirebaseAuthException catch (e) {
      log("FirebaseAuthException: [${e.code}] ${e.message}");
      rethrow;
    } catch (e) {
      log("SignUp Exception: $e");
      rethrow;
    }
    return null;
  }
}
