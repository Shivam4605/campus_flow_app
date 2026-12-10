import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:compus_flow_app/src/features/auth/domain/repositories/login_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/data/repositories/login_service_implemantation.dart';
import '../../features/auth/data/repositories/sign_up_service_implemantation.dart';
import '../../features/auth/domain/repositories/sign_up_service.dart';

final firebaseAuthProvider = Provider<FirebaseAuth>(
  (ref) => FirebaseAuth.instance,
);

final firebaseFireStoreProvider = Provider<FirebaseFirestore>(
  (ref) => FirebaseFirestore.instance,
);

final loginServiceProvider = Provider<LoginService>((ref) {
  return LoginServiceImplemantation(
    firebaseAuth: ref.read(firebaseAuthProvider),
    firebaseFirestore: ref.read(firebaseFireStoreProvider),
  );
});

final signUpServiceProvider = Provider<SignUpService>((ref) {
  return SignUpServiceImplemantation(
    firebaseAuth: ref.read(firebaseAuthProvider),
    firebaseFirestore: ref.read(firebaseFireStoreProvider),
  );
});
