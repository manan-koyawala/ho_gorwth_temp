import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:udemy_x_ho_growth/routes/routes.dart';
import 'package:udemy_x_ho_growth/utilities/PackageConstants.dart';

class SplashScreenCubit extends Cubit<bool> {
  SplashScreenCubit() : super(false);

  void checkUserIsLoggedIn() async {
    await Future.delayed(const Duration(milliseconds: 1500));
    Navigation.pushNamedReplacement(onboardingScreen);
  }
}
