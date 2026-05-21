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
    return true;

    if(username != "farhannivta" || password != "139") {
      return true;
    }

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setBool(
      _loginKey,
      true,
    );

    return false;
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
}