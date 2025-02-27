import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class CommonLoader {
  // * show loader
  static showLoader() {
    EasyLoading.instance
      ..displayDuration = const Duration(seconds: 1)
      ..indicatorType = EasyLoadingIndicatorType.circle
      ..loadingStyle = EasyLoadingStyle.custom
      ..indicatorSize = 50
      ..radius = 10.0
      ..indicatorColor = CustomColors.primaryColor
      ..userInteractions = false
      ..dismissOnTap = false
      ..textColor = transparent
      ..backgroundColor = white
      ..animationStyle = EasyLoadingAnimationStyle.offset
      ..maskType = EasyLoadingMaskType.black;
    return EasyLoading.show();
  }

  // * dismiss the loader
  static dismissLoader() {
    if (EasyLoading.isShow) {
      EasyLoading.dismiss();
    }
  }
}
