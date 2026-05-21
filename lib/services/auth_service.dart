import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {

  AuthService._();

  static final AuthService instance =
      AuthService._();

  static const String _loginKey =
      'is_logged_in';

  Future<bool> login(String username, String password) async {

    if(username.length < 5 || password != "139") {
      return false;
    }

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setBool(
      _loginKey,
      true,
    );

    await prefs.setString(
      "username",
      username,
    );

    return true;
  }

  Future<void> logout() async {

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.remove(_loginKey);

    Get.snackbar(
        "Success", 
        "Log out successfully",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3)
      );
  }

  Future<bool> isLoggedIn() async {

    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getBool(_loginKey)
        ?? false;
  }

  Future<String> getUsername() async {

    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getString("username")
        ?? "mbahon";
  }
}