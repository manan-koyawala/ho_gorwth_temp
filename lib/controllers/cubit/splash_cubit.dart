import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:udemy_x_ho_growth/routes/routes.dart';
import 'package:udemy_x_ho_growth/utilities/PackageConstants.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';

class SplashScreenCubit extends Cubit<bool> {
  SplashScreenCubit() : super(false);

  void checkUserIsLoggedIn() async {
    await Future.delayed(const Duration(milliseconds: 1500));
    printDebug(">>> userToken ${CommonSharedPreferences.getUserToken()}");
    if (CommonSharedPreferences.getIntro()) {
      if (CommonSharedPreferences.getUserToken().isEmpty) {
        Navigation.pushNamedReplacement(signInScreen);
      } else {
        await Future.delayed(const Duration(seconds: 2));
        Navigation.pushNamedReplacement(dashboardScreen);
      }
    } else {
      Navigation.pushNamedReplacement(onboardingScreen);
    }
  }
}

// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:udemy_x_ho_growth/routes/routes.dart';
// import 'package:udemy_x_ho_growth/utilities/PackageConstants.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';

// class SplashScreenCubit extends Cubit<bool> {
//   SplashScreenCubit() : super(false);

//   void checkUserIsLoggedIn() async {
//     await Future.delayed(const Duration(milliseconds: 1500));

//     if (CommonSharedPreferences.getIntro()) {
//       String userToken = CommonSharedPreferences.getUserToken();

//       if (userToken.isEmpty) {
//         Navigation.pushNamedReplacement(signInScreen);
//       } else {
//         var userProfile = await fetchUserProfile(userToken);

//         if (userProfile != null) {
//           // Log user details before showing dashboard
//           print("User Profile Loaded Successfully: $userProfile");

//           // Delay for 2 seconds to let logs appear first
//           await Future.delayed(const Duration(seconds: 2));

//           Navigation.pushNamedReplacement(dashboardScreen);
//         } else {
//           print("Failed to load user profile. Redirecting to Sign In.");
//           Navigation.pushNamedReplacement(signInScreen);
//         }
//       }
//     } else {
//       Navigation.pushNamedReplacement(onboardingScreen);
//     }
//   }

//   // Simulated function to fetch user profile
//   Future<dynamic> fetchUserProfile(String token) async {
//     try {
//       // Simulate network delay
//       await Future.delayed(const Duration(seconds: 2));

//       // Replace this with actual API call logic
//       return token.isNotEmpty
//           ? {"name": "John Doe", "email": "john@example.com"}
//           : null;
//     } catch (e) {
//       print("Error fetching user profile: $e");
//       return null;
//     }
//   }
// }
