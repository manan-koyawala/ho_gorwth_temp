import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:udemy_x_ho_growth/routes/routes.dart';
import 'package:udemy_x_ho_growth/utilities/PackageConstants.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';

class SplashScreenCubit extends Cubit<bool> {
  SplashScreenCubit() : super(false);

  void checkUserIsLoggedIn() async {
    await Future.delayed(const Duration(milliseconds: 1500));
    if (CommonSharedPreferences.getIntro()) {
      if (CommonSharedPreferences.getUserToken().isEmpty) {
        Navigation.pushNamedReplacement(signInScreen);
      } else {
        Navigation.pushNamedReplacement(dashboardScreen);
      }
    } else {
      Navigation.pushNamedReplacement(onboardingScreen);
    }
  }
}
