import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static Future<FirebaseOptions> currentPlatform() async {
    return FirebaseOptions(
      apiKey: 'AIzaSyDFDJANdAUVuevYErvVk-J_IO2DCUWQCQ4',
      appId: '1:335146168737:android:36216dbbb3f5463e9e1be0',
      messagingSenderId: '335146168737',
      projectId: 'campusflow-mobile-app',
      storageBucket: 'campusflow-mobile-app.firebasestorage.app',
    );
  }
}
