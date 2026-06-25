import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static late SharedPreferences prefs;

  static const String KEY_USERNAME = "username";
  static const String KEY_PWD = "password";
  static const String KEY_MPIN = "mpin";
  static const String KEY_IS_LOGGED_IN = "is_logged_in";
  static const String KEY_EMAIL = "email";

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }
  static Future<void> setLoggedIn(bool value) async {
    await prefs.setBool(KEY_IS_LOGGED_IN, value);
  }

  static bool isLoggedIn() {
    return prefs.getBool(KEY_IS_LOGGED_IN) ?? false;
  }
  static Future<void> setUsername(String username) async {
    await prefs.setString(KEY_USERNAME, username);
  }

  static String? getUsername() {
    return prefs.getString(KEY_USERNAME);
  }

  static Future<void> setPwd(String pwd) async {
    await prefs.setString(KEY_PWD, pwd);
  }

  static String? getPwd() {
    return prefs.getString(KEY_PWD);
  }

  static Future<void> setMpin(String mpin) async {
    await prefs.setString(KEY_MPIN, mpin);
  }

  static String? getMpin() {
    return prefs.getString(KEY_MPIN);
  }
  static Future<void> setEmail(String mpin) async {
    await prefs.setString(KEY_EMAIL, mpin);
  }

  static String? getEmail() {
    return prefs.getString(KEY_EMAIL);
  }
  static Future<void> clearSession() async {
    await prefs.clear();
  }
}