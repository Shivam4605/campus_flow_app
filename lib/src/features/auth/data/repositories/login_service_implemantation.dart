import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:compus_flow_app/src/features/auth/domain/repositories/login_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

//import 'package:flutter/material.dart';

import '../../../../core/utils/widgets/flutter_toast.dart';

class LoginServiceImplemantation implements LoginService {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firebaseFirestore;

  const LoginServiceImplemantation({
    required this.firebaseAuth,
    required this.firebaseFirestore,
  });

  @override
  Future<UserCredential?> loginUser({
    required String email,
    required String password,
    required String selectedRole,
  }) async {
    try {
      if (email.trim().isEmpty || password.trim().isEmpty) {
        log("Validation Error: Email and Password cannot be empty.");
        return null;
      }

      UserCredential userCredential = await firebaseAuth
          .signInWithEmailAndPassword(
            email: email.trim(),
            password: password.trim(),
          );

      final user = userCredential.user;
      if (user == null) return null;

      Map<String, dynamic>? userInfo = await fetchUserProfile(user.uid);

      final userRole = userInfo?['role'];
      if (userRole == selectedRole) {
        return userCredential;
      } else {
        await firebaseAuth.signOut();

        await FlutterToast(
          backgroundColor: Colors.black,
          msg: 'This email is registered as $userRole, not $selectedRole.',
          fontSize: 15,
          textColor: Colors.white,
        ).flutterToastWidgets();

        return null;
      }
    } on FirebaseAuthException catch (e) {
      log("FirebaseAuthException in LoginService: [${e.code}] ${e.message}");
      await FlutterToast(
        backgroundColor: Colors.black,
        msg: e.message ?? "Authentication failed",
        fontSize: 15,
        textColor: Colors.white,
      ).flutterToastWidgets();
      rethrow;
    } catch (e) {
      log("Login Error: $e");
      await FlutterToast(
        backgroundColor: Colors.black,
        msg: e.toString(),
        fontSize: 15,
        textColor: Colors.white,
      ).flutterToastWidgets();
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>?> fetchUserProfile(String uid) async {
    try {
      DocumentSnapshot<Map<String, dynamic>> userDoc = await firebaseFirestore
          .collection('users')
          .doc(uid)
          .get();

      if (userDoc.exists && userDoc.data() != null) {
        return userDoc.data() as Map<String, dynamic>;
      }
    } catch (e) {
      log("Error fetching user profile from Firestore: $e");
    }
    return null;
  }
}
