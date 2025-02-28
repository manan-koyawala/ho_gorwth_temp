import 'package:shared_preferences/shared_preferences.dart';

class CommonSharedPreferences {
  static late SharedPreferences prefs;

  static String introValue = "intro_value";

  static Future<void> preference() async {
    prefs = await SharedPreferences.getInstance();
  }

  // * to set intro screen
  static setIntro(bool introBool) async {
    return await prefs.setBool(introValue, introBool);
  }

  static getIntro() {
    return prefs.getBool(introValue) ?? false;
  }

  static getUserToken() {}

  static getUserTempToken() {}
}
