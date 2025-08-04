// ignore_for_file: empty_catches

import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static const String _keyIsLoggedIn = 'isLoggedIn';
  static const String _keyUserEmail = 'userEmail';
  static const String _keyUserId = 'userId';

  // session save - login session
  static Future<bool> saveLoginSession({
    required String email,
    String? userId,
  }) async {
    try {
      SharedPreferences sharedPref = await SharedPreferences.getInstance();
      await sharedPref.setBool(_keyIsLoggedIn, true);
      await sharedPref.setString(_keyUserEmail, email);

      if (userId != null) {
        await sharedPref.setString(_keyUserId, userId);
      }

      return true;
    } catch (e) {
      log('Error saving login session: $e');
      return false;
    }
  }

  // check user is logged in or not
  static Future<bool> isLoggedIn() async {
    try {
      SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      return sharedPreferences.getBool(_keyIsLoggedIn) ?? false;
    } catch (e) {
      log('Error checking login status: $e');
      return false;
    }
  }

  // logout
  static Future<bool> clearSession() async {
    try {
      SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      await sharedPreferences.remove(_keyIsLoggedIn);
      await sharedPreferences.remove(_keyUserEmail);
      await sharedPreferences.remove(_keyUserId);

      return true;
    } catch (e) {
      log('Error clearing preferences: $e');
      return false;
    }
  }
}
