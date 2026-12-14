import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:compus_flow_app/src/features/auth/domain/repositories/login_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/widgets/flutter_toast.dart';

class LoginServiceImplemantation implements LoginService {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firebaseFirestore;

  const LoginServiceImplemantation({
    required FirebaseAuth firebaseAuth,
    required FirebaseFirestore firebaseFirestore,
  }) : _firebaseAuth = firebaseAuth,
       _firebaseFirestore = firebaseFirestore;

  @override
  Future<UserCredential?> loginUser({
    required String email,
    required String password,
    required String selectedRole,
  }) async {
    try {
      // Validate input
      if (email.trim().isEmpty || password.isEmpty) {
        await _showToast('Please enter email and password.');
        return null;
      }

      // Normalize selected role
      final normalizedRole = selectedRole.trim().toLowerCase();

      if (normalizedRole != 'student' && normalizedRole != 'faculty') {
        await _showToast('Invalid selected role.');
        return null;
      }

      // Authenticate user
      final UserCredential userCredential = await _firebaseAuth
          .signInWithEmailAndPassword(email: email.trim(), password: password);

      final user = userCredential.user;

      if (user == null) {
        await _firebaseAuth.signOut();
        return null;
      }

      // Fetch user profile
      final userInfo = await fetchUserProfile(user.uid);

      if (userInfo == null) {
        await _firebaseAuth.signOut();
        await _showToast('User profile not found.');
        return null;
      }

      // Retrieve registered role
      final String userRole =
          userInfo['role']?.toString().trim().toLowerCase() ?? '';

      // Validate registered role
      if (userRole != 'student' && userRole != 'faculty') {
        await _firebaseAuth.signOut();
        await _showToast('Invalid registered user role.');
        return null;
      }

      // Compare selected and registered roles
      if (userRole != normalizedRole) {
        await _firebaseAuth.signOut();

        await _showToast(
          'This email is registered as $userRole, '
          'not $normalizedRole.',
        );

        return null;
      }

      log('Login successful');
      log('Authenticated role: $userRole');

      return userCredential;
    } on FirebaseAuthException catch (e) {
      log('FirebaseAuthException: [${e.code}] ${e.message}');

      await _showToast(e.message ?? 'Authentication failed.');

      rethrow;
    } catch (e) {
      log('Login Error: $e');

      await _showToast('Unable to complete login. Please try again.');

      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>?> fetchUserProfile(String uid) async {
    try {
      final DocumentSnapshot<Map<String, dynamic>> userDoc =
          await _firebaseFirestore.collection('users').doc(uid).get();

      if (!userDoc.exists) {
        log('User profile does not exist.');
        return null;
      }

      return userDoc.data();
    } catch (e) {
      log('Error fetching user profile: $e');
      return null;
    }
  }

  // Reusable toast
  Future<void> _showToast(String message) async {
    await FlutterToast(
      backgroundColor: Colors.black,
      msg: message,
      fontSize: 15,
      textColor: Colors.white,
    ).flutterToastWidgets();
  }
}
