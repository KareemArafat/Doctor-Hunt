import 'dart:convert';

import 'package:doctor_hunt/app/features/auth/data/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class SharedPref {
  static Future<void> setOnboarding() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding', false);
  }

  static Future<bool> getOnboarding() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool('onboarding') ?? true;
  }

  static Future<void> setIsAdmin(bool isAdmin) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isAdmin', isAdmin);
  }

  static Future<bool> getIsAdmin() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isAdmin') ?? false;
  }

  static Future<void> setUserModel(UserModel user) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('user', jsonEncode(user.toJson()));
  }

  static Future<UserModel> getUserModel() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('user');
    if (raw == null || raw.isEmpty) {
      return UserModel(id: '', name: '', email: '', isAdmin: false);
    }
    final Map<String, dynamic> userMap = jsonDecode(raw);
    return UserModel.fromJson(userMap);
  }

  static Future<void> signOutClear() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
    await prefs.remove('isAdmin');
  }

  static Future<void> setGeminiApiKey(String apiKey) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('gemini_api_key', apiKey.trim());
  }

  static Future<String> getGeminiApiKey() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('gemini_api_key') ?? '';
  }

  static Future<void> clearGeminiApiKey() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('gemini_api_key');
  }
}
