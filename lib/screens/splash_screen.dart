import 'package:intl/intl.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_state.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class SplashScreen extends StatelessWidget with utils {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Call UserProfile API before proceeding
    context.read<UserProfileBloc>().add(UserProfileLoadEvent());
    Repository.updateData();

    return MultiBlocListener(
      listeners: [
        BlocListener<SplashScreenCubit, bool>(
          listener: (context, state) {
            debugPrint("SplashScreen: Splash process completed.");
          },
        ),
        BlocListener<UserProfileBloc, UserProfileState>(
          listener: (context, state) async {
            if (state is UserProfileErrorState) {
              CommonLoader.dismissLoader();
              toast(CustomStrings.something_went_wrong);
              CommonLogic.onLogout();
            } else if (state is UserProfileLoadedState) {
              CommonLoader.dismissLoader();
              UserProfileModel userProfileModel = state.userProfileModel;
              debugPrint(">>> User profile successfully loaded!");

              // * Store user profile data in shared preferences
              await CommonSharedPreferences.setUserName(
                  "${userProfileModel.getMe.firstName} ${userProfileModel.getMe.lastName}");
              await CommonSharedPreferences.setUserEmail(
                  userProfileModel.getMe.email);

              if (userProfileModel.getMe.userProfile.isNotEmpty) {
                var profile = userProfileModel.getMe.userProfile[0];

                if (profile.imageUrl.isNotEmpty) {
                  await CommonSharedPreferences.setProfileImgUrl(
                      profile.imageUrl);

                  String serverImgName = profile.imageUrl
                      .substring(profile.imageUrl.lastIndexOf("/") + 1);
                  String mainImgName = serverImgName
                      .substring(serverImgName.lastIndexOf("_") + 1);

                  await CommonSharedPreferences.setProfileImgName(mainImgName);
                }

                await CommonSharedPreferences.setUserMobileNumber(
                    profile.mobileNo);
                await CommonSharedPreferences.setUserGender(profile.gender);

                if (profile.dob != null) {
                  await CommonSharedPreferences.setUserDOB(
                      DateFormat("dd-MM-yyyy").format(profile.dob!));
                }
              }

              if (userProfileModel.getMe.userAddress.isNotEmpty) {
                await CommonSharedPreferences.setUserAddress(
                    userProfileModel.getMe.userAddress[0].address);
              }

              await CommonSharedPreferences.setMobileVerified(
                  userProfileModel.getMe.isMobileNumberVerified);
              await CommonSharedPreferences.setEmailVerified(
                  userProfileModel.getMe.isVerified);

              debugPrint(">>> All user profile data successfully stored.");

              // Now safely update additional data
              await Repository.updateData();
              debugPrint(">>> Repository Data Updated Successfully!");

              toast(CustomStrings.login_success);

              // Navigate to dashboard only when everything is ready
              Navigation.pushNamedReplacement(dashboardScreen);
            }
          },
        ),
      ],
      child: BlocBuilder<SplashScreenCubit, bool>(
        bloc: context.read<SplashScreenCubit>()..checkUserIsLoggedIn(),
        builder: (context, state) {
          return Scaffold(
            backgroundColor: theme.canvasColor,
            body: Center(
              child: SizedBox(
                width: getScreenWidth(context) * .6,
                child: Image.asset(
                  theme.brightness == Brightness.light
                      ? CustomImages.app_logo_dark
                      : CustomImages.app_logo_light,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}


// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_event.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// class SplashScreen extends StatelessWidget with utils {
//   const SplashScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     // Call UserProfile API before proceeding
//     context.read<UserProfileBloc>().add(UserProfileLoadEvent());

//     return MultiBlocListener(
//       listeners: [
//         BlocListener<SplashScreenCubit, bool>(
//           listener: (context, state) {
//             debugPrint("SplashScreen: Splash process completed.");
//           },
//         ),
//       ],
//       child: BlocBuilder<SplashScreenCubit, bool>(
//         bloc: context.read<SplashScreenCubit>()..checkUserIsLoggedIn(),
//         builder: (context, state) {
//           return Scaffold(
//             backgroundColor: theme.canvasColor,
//             body: Center(
//               child: SizedBox(
//                 width: getScreenWidth(context) * .6,
//                 child: Image.asset(
//                   theme.brightness == Brightness.light
//                       ? CustomImages.app_logo_dark
//                       : CustomImages.app_logo_light,
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


// import 'dart:async';
// import 'package:intl/intl.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/Ho-Growth-Profile/ho_growth_profile_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/Ho-Growth-Profile/ho_growth_profile_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/Ho-Growth-Profile/ho_growth_profile_state.dart';
// import 'package:udemy_x_ho_growth/models/ho_growth_profile_model.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     _fetchUserData();
//   }

//   void _fetchUserData() {
//     final token = CommonSharedPreferences.getUserToken();

//     debugPrint(">>> Retrieved Token in SplashScreen: $token");

//     if (token.isNotEmpty) {
//       debugPrint(">>> Token found, fetching user data...");
//       context.read<HoGrowthProfileBloc>().add(HoGrowthProfileLoadEvent());
//     } else {
//       debugPrint(">>> No token found, navigating to next screen...");
//       _navigateToNextScreen();
//     }
//   }

//   void _saveUserTokenAndFetchProfile(String newToken) {
//     CommonSharedPreferences.setUserToken(newToken).then((_) {
//       final storedToken = CommonSharedPreferences.getUserToken();
//       debugPrint(">>> Token Successfully Stored: $storedToken");

//       if (storedToken.isNotEmpty) {
//         debugPrint(">>> Calling API with Stored Token...");
//         context.read<HoGrowthProfileBloc>().add(HoGrowthProfileLoadEvent());
//       } else {
//         debugPrint(">>> ERROR: Token storage failed!");
//       }
//     });
//   }

//   void _navigateToNextScreen() {
//     Timer(const Duration(seconds: 2), () {
//       final userToken = CommonSharedPreferences.getUserToken();
//       final isIntroSeen = CommonSharedPreferences.getIntro();

//       if (isIntroSeen) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//             builder: (context) => userToken.isNotEmpty
//                 ? const DashboardScreen()
//                 : const SignInScreen(),
//           ),
//         );
//       } else {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => OnBoardingScreen()),
//         );
//       }
//     });
//   }

//   void _saveUserProfileData(HoGrowthProfileModel profile) {
//     CommonSharedPreferences.setUserName(
//         "${profile.getMe.firstName} ${profile.getMe.lastName}");
//     CommonSharedPreferences.setUserEmail(profile.getMe.email);

//     if (profile.getMe.userProfile.isNotEmpty &&
//         profile.getMe.userProfile[0].imageUrl.isNotEmpty) {
//       CommonSharedPreferences.setProfileImgUrl(
//           profile.getMe.userProfile[0].imageUrl);
//       String serverImgName =
//           profile.getMe.userProfile[0].imageUrl.split("/").last;
//       String mainImgName = serverImgName.split("_").last;
//       CommonSharedPreferences.setProfileImgName(mainImgName);
//     }

//     CommonSharedPreferences.setMobileVerified(
//         profile.getMe.isMobileNumberVerified);
//     CommonSharedPreferences.setEmailVerified(profile.getMe.isVerified);

//     if (profile.getMe.userProfile.isNotEmpty) {
//       CommonSharedPreferences.setUserMobileNumber(
//           profile.getMe.userProfile[0].mobileNo);
//       CommonSharedPreferences.setUserGender(
//           profile.getMe.userProfile[0].gender);
//       if (profile.getMe.userProfile[0].dob != null) {
//         CommonSharedPreferences.setUserDOB(
//             DateFormat("dd-MM-yyyy").format(profile.getMe.userProfile[0].dob!));
//       }
//     }

//     if (profile.getMe.userAddress.isNotEmpty) {
//       CommonSharedPreferences.setUserAddress(
//           profile.getMe.userAddress[0].address);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: theme.canvasColor,
//       body: Stack(
//         children: [
//           Center(
//             child: Image.asset(
//               theme.brightness == Brightness.light
//                   ? CustomImages.app_logo_dark
//                   : CustomImages.app_logo_light,
//             ),
//           ),
//           BlocConsumer<HoGrowthProfileBloc, HoGrowthProfileState>(
//             listener: (context, state) {
//               if (state is HoGrowthProfileErrorState) {
//                 printDebug(">>> API Error: ${state.errorMessage}");
//                 CommonLoader.dismissLoader();
//                 toast(CustomStrings.something_went_wrong);
//                 CommonLogic.onLogout();
//                 _navigateToNextScreen();
//               } else if (state is HoGrowthProfileLoadedState) {
//                 printDebug(">>> API Success: User profile loaded");
//                 CommonLoader.dismissLoader();
//                 _saveUserProfileData(state.hoGrowthProfileModel);
//                 _navigateToNextScreen();
//               }
//             },
//             builder: (context, state) {
//               return const SizedBox.shrink();
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

