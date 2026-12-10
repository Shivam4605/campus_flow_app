import 'dart:developer';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../main.dart';
import 'user_model.dart';

part 'user_controller.g.dart';

@Riverpod(keepAlive: true)
@riverpod
class UserController extends _$UserController {
  @override
  UserState build() {
    final prefs = ref.read(sharedPreferencesProvider);

    final bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    final String email = prefs.getString('email') ?? '';
    final String role = prefs.getString('role') ?? '';
    final String userID = prefs.getString('userID') ?? '';
    final String userName = prefs.getString('userName') ?? '';

    return UserState(
      isLoggedIn: isLoggedIn,
      email: email,
      role: role,
      userID: userID,
      userName: userName,
    );
  }

  Future<void> setUserControllerData({
    String? userName,
    String? role,
    String? userID,
    bool? isLoggedIn,
    String? email,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    if (isLoggedIn != null) {
      bool saved = await prefs.setBool('isLoggedIn', isLoggedIn);
      log("SAVE CHECK -> isSetBoolSuccess: $saved, valueSaved: $isLoggedIn");
    }
    if (email!.isNotEmpty) {
      await prefs.setString('email', email);
    }
    if (role!.isNotEmpty) {
      await prefs.setString('role', role);
    }
    if (userID!.isNotEmpty) {
      await prefs.setString('userID', userID);
    }
    if (userName!.isNotEmpty) {
      await prefs.setString('userName', userName);
    }

    log("Logged In $isLoggedIn");

    state = UserState(
      isLoggedIn: isLoggedIn ?? false,
      email: email,
      role: role,
      userID: userID,
      userName: userName,
    );
  }

  Future<void> loadUserDataFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();

    final bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    final String email = prefs.getString('email') ?? '';
    final String role = prefs.getString('role') ?? '';
    final String userID = prefs.getString('userID') ?? '';
    final String userName = prefs.getString('userName') ?? '';

    state = UserState(
      isLoggedIn: isLoggedIn,
      email: email,
      role: role,
      userID: userID,
      userName: userName,
    );
  }

  Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    state = const UserState();
  }
}
