import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';

class CommonLogic {
  // * check internet connectivity
  static Future<bool> isConnection() async {
    return await InternetConnectionChecker.instance.hasConnection;
  }

  // * reset preferences
  static onLogout() {
    CommonSharedPreferences.setUserToken("");
    CommonSharedPreferences.clearAllPref();
  }

  static void print_(String s) {}
}
