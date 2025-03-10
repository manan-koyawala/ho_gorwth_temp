// import 'package:intl/intl.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_state.dart';

// class SignInScreen extends StatefulWidget {
//   const SignInScreen({super.key});

//   @override
//   _SignInScreenState createState() => _SignInScreenState();
// }

// class _SignInScreenState extends State<SignInScreen> {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   bool _isLoading = false;

// //signin google
//   Future<void> signInWithGoogle() async {
//     setState(() {
//       _isLoading = true;
//     });

//     try {
//       final GoogleSignIn googleSignIn = GoogleSignIn();
//       final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

//       if (googleUser == null) {
//         setState(() {
//           _isLoading = false;
//         });
//         return;
//       }

//       final GoogleSignInAuthentication googleAuth =
//           await googleUser.authentication;

//       final AuthCredential credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );

//       await _auth.signInWithCredential(credential);

//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Google Sign-In Successful')),
//         );

//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const DashboardScreen()),
//         );
//       }
//     } catch (e) {
//       debugPrint("Google Sign-In Error: ${e.toString()}");
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//           content: Text('Google Sign-In Error: ${e.toString()}'),
//           backgroundColor: Colors.red,
//         ));
//       }
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     }
//   }

//   final emailCtr = TextEditingController();
//   final passwordCtr = TextEditingController();
//   final formKey = GlobalKey<FormState>();
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final textColor = theme.textTheme.bodyLarge?.color;
//     final isDarkMode = theme.brightness == Brightness.dark;

//     final borderColor = isDarkMode ? Colors.white : Colors.grey;

//     return Stack(
//       children: [
//         // * user login
//         BlocConsumer<UserLoginBloc, UserLoginState>(
//           listener: (context, state) {
//             if (state is UserLoginLoadingState) {
//               CommonLoader.showLoader();
//               printDebug(">>> LOADING...");
//             } else if (state is UserLoginErrorState) {
//               CommonLoader.dismissLoader();
//               toast(state.errorMessage);
//             } else if (state is UserLoginSuccessState) {
//               printDebug(">>> GOT THE DATA");

//               CommonSharedPreferences.setUserToken(
//                   state.userLoginModel.loginUser!.access_token);
//               printDebug(">>> TOKEN ${CommonSharedPreferences.getUserToken()}");

//               Repository.updateData();

//               context.read<UserProfileBloc>().add(UserProfileLoadEvent());
//             }
//           },
//           builder: (context, state) {
//             return const SizedBox.shrink();
//           },
//         ),
//         // * user profile
//         BlocConsumer<UserProfileBloc, UserProfileState>(
//           listener: (context, state) {
//             if (state is UserProfileErrorState) {
//               CommonLoader.dismissLoader();
//               toast(CustomStrings.something_went_wrong);
//               CommonLogic.onLogout();
//             } else if (state is UserProfileLoadedState) {
//               CommonLoader.dismissLoader();
//               printDebug(">>> GGGGGGGGGGGGGGGGGGGGGGGG");

//               UserProfileModel userProfileModel = state.userProfileModel;

//               // * set data in pref
//               CommonSharedPreferences.setUserName(
//                   "${userProfileModel.getMe.firstName} ${userProfileModel.getMe.lastName}");
//               CommonSharedPreferences.setUserEmail(
//                   userProfileModel.getMe.email);

//               if (userProfileModel.getMe.userProfile[0].imageUrl.isNotEmpty) {
//                 CommonSharedPreferences.setProfileImgUrl(
//                     userProfileModel.getMe.userProfile[0].imageUrl);
//                 String serverImgName =
//                     userProfileModel.getMe.userProfile[0].imageUrl.substring(
//                   userProfileModel.getMe.userProfile[0].imageUrl
//                           .lastIndexOf("/") +
//                       1,
//                 );

//                 String mainImgName = serverImgName.substring(
//                   serverImgName.lastIndexOf("_") + 1,
//                 );

//                 CommonSharedPreferences.setProfileImgName(mainImgName);
//               }
//               CommonSharedPreferences.setMobileVerified(
//                   userProfileModel.getMe.isMobileNumberVerified);
//               CommonSharedPreferences.setEmailVerified(
//                   userProfileModel.getMe.isVerified);

//               if (userProfileModel.getMe.userProfile.isNotEmpty) {
//                 CommonSharedPreferences.setUserMobileNumber(
//                     userProfileModel.getMe.userProfile[0].mobileNo);
//                 CommonSharedPreferences.setUserGender(
//                     userProfileModel.getMe.userProfile[0].gender);
//                 if (userProfileModel.getMe.userProfile[0].dob != null) {
//                   CommonSharedPreferences.setUserDOB(DateFormat("dd-MM-yyyy")
//                       .format(userProfileModel.getMe.userProfile[0].dob!));
//                 }
//               }

//               if (userProfileModel.getMe.userAddress.isNotEmpty) {
//                 CommonSharedPreferences.setUserAddress(
//                     userProfileModel.getMe.userAddress[0].address);
//               }

//               toast(CustomStrings.login_success);
//               Navigation.pushNamedReplacement(dashboardScreen);
//             }
//           },
//           builder: (context, state) {
//             return const SizedBox.shrink();
//           },
//         ),
//         SafeArea(
//             child: Scaffold(
//           backgroundColor: theme.canvasColor,
//           body: SingleChildScrollView(
//             keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   const SizedBox(height: 50),
//                   Center(
//                     child: Image.asset(
//                       CustomImages.app_logo_dark,
//                       height: 50,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Center(
//                     child: Image.asset(
//                       CustomImages.login_asset,
//                       height: 150,
//                     ),
//                   ),
//                   const SizedBox(height: 30),
//                   Form(
//                       key: formKey,
//                       child: Column(
//                         children: [
//                           buildTextField(emailCtr, "Email ID", "Enter Email ID",
//                               false, textColor, borderColor, (val) {
//                             return Validator.validateEmail(val);
//                           }),
//                           const SizedBox(height: 15),
//                           buildTextField(
//                               passwordCtr,
//                               "Password",
//                               "Enter Password",
//                               true,
//                               textColor,
//                               borderColor, (val) {
//                             return Validator.fieldRequired(val);
//                           }),
//                         ],
//                       )),
//                   const SizedBox(height: 10),
//                   Align(
//                     alignment: Alignment.centerRight,
//                     child: GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => ForgotPasswordScreen()),
//                         );
//                       },
//                       child: Text(
//                         "Forgot Password?",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: textColor,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   ElevatedButton(
//                     onPressed: () {
//                       if (formKey.currentState!.validate()) {
//                         removeFocus();
//                         context.read<UserLoginBloc>().add(
//                               UserLoginSubmitEvent(
//                                 email: emailCtr.text.trim().toString(),
//                                 password: passwordCtr.text.trim().toString(),
//                               ),
//                             );
//                         printDebug(
//                             ">>> EMAIL : ${emailCtr.text.trim().toString()}");
//                         printDebug(
//                             ">>> PASSWORD : ${passwordCtr.text.trim().toString()}");
//                       }
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFFFFCD00),
//                       minimumSize: const Size(double.infinity, 50),
//                       elevation: 12.0,
//                       padding: const EdgeInsets.symmetric(vertical: 10),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.zero,
//                       ),
//                       textStyle: const TextStyle(color: Colors.white),
//                     ),
//                     child: const Text(
//                       'Sign In',
//                       style: TextStyle(
//                         color: Colors.black,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Row(
//                     children: const [
//                       Expanded(
//                           child: Divider(thickness: 1, color: Colors.black26)),
//                       Padding(
//                         padding: EdgeInsets.symmetric(horizontal: 10),
//                         child: Text("Or"),
//                       ),
//                       Expanded(
//                           child: Divider(thickness: 1, color: Colors.black26)),
//                     ],
//                   ),
//                   const SizedBox(height: 20),
//                   OutlinedButton.icon(
//                     onPressed: signInWithGoogle,
//                     icon: Image.asset(
//                       CustomImages.auth_with_google,
//                       height: 24,
//                     ),
//                     label: Text(
//                       "Continue with Google",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: isDarkMode ? Colors.white : Colors.black,
//                       ),
//                     ),
//                     style: OutlinedButton.styleFrom(
//                       splashFactory: NoSplash.splashFactory,
//                       side: BorderSide(
//                         color: isDarkMode ? Colors.white : Colors.black,
//                       ),
//                       padding: const EdgeInsets.symmetric(vertical: 10),
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.zero),
//                       backgroundColor: Colors.transparent,
//                       minimumSize: const Size(double.infinity, 50),
//                     ),
//                   ),

//                   /// **Added space here**
//                   const SizedBox(height: 130),

//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const Text("Don't have an account? "),
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (context) => SignUpScreen()),
//                           );
//                         },
//                         child: Text(
//                           "Sign Up",
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             color: textColor,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//           ),
//         )),
//       ],
//     );
//   }

//   Widget buildTextField(
//       TextEditingController controller,
//       String label,
//       String hint,
//       bool isPassword,
//       Color? textColor,
//       Color borderColor,
//       String? Function(String?)? validator) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: const TextStyle(fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 5),
//         TextFormField(
//           controller: controller,
//           validator: validator,
//           obscureText: isPassword,
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: TextStyle(color: textColor?.withOpacity(0.6)),
//             border: OutlineInputBorder(
//               borderSide: BorderSide(color: borderColor),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderSide: BorderSide(color: borderColor),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderSide: BorderSide(color: borderColor),
//             ),
//             suffixIcon: isPassword ? const Icon(Icons.visibility_off) : null,
//           ),
//           style: TextStyle(color: textColor),
//         ),
//       ],
//     );
//   }
// }

import 'package:intl/intl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_state.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  _SignInScreenState createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool _isLoading = false;

//signin google
  Future<void> signInWithGoogle() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final GoogleSignIn googleSignIn = GoogleSignIn();
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        setState(() {
          _isLoading = false;
        });
        return;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await _auth.signInWithCredential(credential);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Google Sign-In Successful')),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const DashboardScreen()),
        );
      }
    } catch (e) {
      debugPrint("Google Sign-In Error: ${e.toString()}");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Google Sign-In Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  final emailCtr = TextEditingController();
  final passwordCtr = TextEditingController();
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyLarge?.color;
    final isDarkMode = theme.brightness == Brightness.dark;

    final borderColor = isDarkMode ? Colors.white : Colors.grey;

    return Stack(
      children: [
        // * user login
        BlocConsumer<UserLoginBloc, UserLoginState>(
          listener: (context, state) {
            if (state is UserLoginLoadingState) {
              CommonLoader.showLoader();
              printDebug(">>> LOADING...");
            } else if (state is UserLoginErrorState) {
              CommonLoader.dismissLoader();
              toast(state.errorMessage);
            } else if (state is UserLoginSuccessState) {
              printDebug(">>> GOT THE DATA");

              CommonSharedPreferences.setUserToken(
                  state.userLoginModel.loginUser!.access_token);
              printDebug(">>> TOKEN ${CommonSharedPreferences.getUserToken()}");

              Repository.updateData();

              context.read<UserProfileBloc>().add(UserProfileLoadEvent());
            }
          },
          builder: (context, state) {
            return const SizedBox.shrink();
          },
        ),
        // * user profile
        BlocConsumer<UserProfileBloc, UserProfileState>(
          listener: (context, state) {
            if (state is UserProfileErrorState) {
              CommonLoader.dismissLoader();
              toast(CustomStrings.something_went_wrong);
              CommonLogic.onLogout();
            } else if (state is UserProfileLoadedState) {
              CommonLoader.dismissLoader();
              printDebug(">>> GGGGGGGGGGGGGGGGGGGGGGGG");

              UserProfileModel userProfileModel = state.userProfileModel;

              // * set data in pref
              CommonSharedPreferences.setUserName(
                  "${userProfileModel.getMe.firstName} ${userProfileModel.getMe.lastName}");
              CommonSharedPreferences.setUserEmail(
                  userProfileModel.getMe.email);

              if (userProfileModel.getMe.userProfile[0].imageUrl.isNotEmpty) {
                CommonSharedPreferences.setProfileImgUrl(
                    userProfileModel.getMe.userProfile[0].imageUrl);
                String serverImgName =
                    userProfileModel.getMe.userProfile[0].imageUrl.substring(
                  userProfileModel.getMe.userProfile[0].imageUrl
                          .lastIndexOf("/") +
                      1,
                );

                String mainImgName = serverImgName.substring(
                  serverImgName.lastIndexOf("_") + 1,
                );

                CommonSharedPreferences.setProfileImgName(mainImgName);
              }
              CommonSharedPreferences.setMobileVerified(
                  userProfileModel.getMe.isMobileNumberVerified);
              CommonSharedPreferences.setEmailVerified(
                  userProfileModel.getMe.isVerified);

              if (userProfileModel.getMe.userProfile.isNotEmpty) {
                CommonSharedPreferences.setUserMobileNumber(
                    userProfileModel.getMe.userProfile[0].mobileNo);
                CommonSharedPreferences.setUserGender(
                    userProfileModel.getMe.userProfile[0].gender);
                if (userProfileModel.getMe.userProfile[0].dob != null) {
                  CommonSharedPreferences.setUserDOB(DateFormat("dd-MM-yyyy")
                      .format(userProfileModel.getMe.userProfile[0].dob!));
                }
              }

              if (userProfileModel.getMe.userAddress.isNotEmpty) {
                CommonSharedPreferences.setUserAddress(
                    userProfileModel.getMe.userAddress[0].address);
              }

              toast(CustomStrings.login_success);
              Navigation.pushNamedReplacement(dashboardScreen);
            }
          },
          builder: (context, state) {
            return const SizedBox.shrink();
          },
        ),
        SafeArea(
            child: Scaffold(
          backgroundColor: theme.canvasColor,
          body: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 50),
                  Center(
                    child: Image.asset(
                      CustomImages.app_logo_dark,
                      height: 50,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Image.asset(
                      CustomImages.login_asset,
                      height: 150,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Form(
                      key: formKey,
                      child: Column(
                        children: [
                          buildTextField(emailCtr, "Email ID", "Enter Email ID",
                              false, textColor, borderColor, (val) {
                            return Validator.validateEmail(val);
                          }),
                          const SizedBox(height: 15),
                          buildTextField(
                              passwordCtr,
                              "Password",
                              "Enter Password",
                              true,
                              textColor,
                              borderColor, (val) {
                            return Validator.fieldRequired(val);
                          }),
                        ],
                      )),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ForgotPasswordScreen()),
                        );
                      },
                      child: Text(
                        "Forgot Password?",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        removeFocus();
                        context.read<UserLoginBloc>().add(
                              UserLoginSubmitEvent(
                                email: emailCtr.text.trim().toString(),
                                password: passwordCtr.text.trim().toString(),
                              ),
                            );
                        printDebug(
                            ">>> EMAIL : ${emailCtr.text.trim().toString()}");
                        printDebug(
                            ">>> PASSWORD : ${passwordCtr.text.trim().toString()}");
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFCD00),
                      minimumSize: const Size(double.infinity, 50),
                      elevation: 12.0,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                      textStyle: const TextStyle(color: Colors.white),
                    ),
                    child: const Text(
                      'Sign In',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: const [
                      Expanded(
                          child: Divider(thickness: 1, color: Colors.black26)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text("Or"),
                      ),
                      Expanded(
                          child: Divider(thickness: 1, color: Colors.black26)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  OutlinedButton.icon(
                    onPressed: signInWithGoogle,
                    icon: Image.asset(
                      CustomImages.auth_with_google,
                      height: 24,
                    ),
                    label: Text(
                      "Continue with Google",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      splashFactory: NoSplash.splashFactory,
                      side: BorderSide(
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero),
                      backgroundColor: Colors.transparent,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                  ),

                  /// **Added space here**
                  const SizedBox(height: 130),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account? "),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => SignUpScreen()),
                          );
                        },
                        child: Text(
                          "Sign Up",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        )),
      ],
    );
  }

  Widget buildTextField(
      TextEditingController controller,
      String label,
      String hint,
      bool isPassword,
      Color? textColor,
      Color borderColor,
      String? Function(String?)? validator) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 5),
        TextFormField(
          controller: controller,
          validator: validator,
          obscureText: isPassword,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: textColor?.withOpacity(0.6)),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor),
            ),
            suffixIcon: isPassword ? const Icon(Icons.visibility_off) : null,
          ),
          style: TextStyle(color: textColor),
        ),
      ],
    );
  }
}






//without google signin
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// class SignInScreen extends StatelessWidget {
//   const SignInScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final textColor = theme.textTheme.bodyLarge?.color;
//     final isDarkMode = theme.brightness == Brightness.dark;
//     final borderColor = isDarkMode ? Colors.white : Colors.grey;

//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: theme.canvasColor,
//         body: SingleChildScrollView(
//           keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 const SizedBox(height: 50),
//                 Center(
//                   child: Image.asset(
//                     CustomImages.app_logo_dark, // Fixed naming
//                     height: 50,
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 Center(
//                   child: Image.asset(
//                     CustomImages.login_asset,
//                     height: 150,
//                   ),
//                 ),
//                 const SizedBox(height: 30),
//                 buildTextField("Email ID", "Enter Email ID", false, textColor,
//                     borderColor),
//                 const SizedBox(height: 15),
//                 buildTextField(
//                     "Password", "Enter Password", true, textColor, borderColor),
//                 const SizedBox(height: 10),
//                 Align(
//                   alignment: Alignment.centerRight,
//                   child: GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (context) => ForgotPasswordScreen()),
//                       );
//                     },
//                     child: Text(
//                       "Forgot Password?",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: textColor,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 15),
//                 ElevatedButton(
//                   onPressed: () {
//                     Navigation.pushNamedReplacement(dashboardScreen);
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFFFFCD00),
//                     minimumSize: const Size(double.infinity, 50),
//                     elevation: 12.0,
//                     padding: const EdgeInsets.symmetric(vertical: 10),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.zero,
//                     ),
//                     textStyle: const TextStyle(color: Colors.white),
//                   ),
//                   child: const Text(
//                     'Sign In',
//                     style: TextStyle(
//                       color: Colors.black,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 Row(
//                   children: const [
//                     Expanded(
//                         child: Divider(thickness: 1, color: Colors.black26)),
//                     Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 10),
//                       child: Text("Or"),
//                     ),
//                     Expanded(
//                         child: Divider(thickness: 1, color: Colors.black26)),
//                   ],
//                 ),
//                 const SizedBox(height: 20),
//                 OutlinedButton.icon(
//                   onPressed: () {},
//                   icon: Image.asset(
//                     CustomImages.auth_with_google,
//                     height: 24,
//                   ),
//                   label: Text(
//                     "Continue with Google",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: isDarkMode ? Colors.white : Colors.black,
//                     ),
//                   ),
//                   style: OutlinedButton.styleFrom(
//                     splashFactory: NoSplash.splashFactory,
//                     side: BorderSide(
//                       color: isDarkMode ? Colors.white : Colors.black,
//                     ),
//                     padding: const EdgeInsets.symmetric(vertical: 10),
//                     shape:
//                         RoundedRectangleBorder(borderRadius: BorderRadius.zero),
//                     backgroundColor: Colors.transparent,
//                     minimumSize: const Size(double.infinity, 50),
//                   ),
//                 ),

//                 /// **Added space here**
//                 const SizedBox(height: 130),

//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text("Don't have an account? "),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => SignUpScreen()),
//                         );
//                       },
//                       child: Text(
//                         "Sign Up",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: textColor,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 20),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget buildTextField(String label, String hint, bool isPassword,
//       Color? textColor, Color borderColor) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: const TextStyle(fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 5),
//         TextField(
//           obscureText: isPassword,
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: TextStyle(color: textColor?.withOpacity(0.6)),
//             border: OutlineInputBorder(
//               borderSide: BorderSide(color: borderColor),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderSide: BorderSide(color: borderColor),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderSide: BorderSide(color: borderColor),
//             ),
//             suffixIcon: isPassword ? const Icon(Icons.visibility_off) : null,
//           ),
//           style: TextStyle(color: textColor),
//         ),
//       ],
//     );
//   }
// }



// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// class SignInScreen extends StatelessWidget
//     with text_with_button, utils, formField {
//   const SignInScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return SafeArea(
//       child: Scaffold(
//         body: Column(
//           children: [
//             Expanded(
//                 child: CustomScroll(
//               child: Container(
//                 width: getScreenWidth(context),
//                 color: theme.canvasColor,
//                 child: CP(
//                   h: 16,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       sizeH(35),
//                       SizedBox(
//                           height: getScreenHeight(context) / 6,
//                           width: getScreenWidth(context),
//                           child: Placeholder()),
//                       sizeH25(),
//                       text(
//                           text: CustomStrings.sign_in_title,
//                           fontSize: 24,
//                           fontWeight: 7,
//                           textColor: theme.cardColor,
//                           textAlign: TextAlign.center),
//                       sizeH25(),
//                       textFormField(
//                           context: context,
//                           hintText: CustomStrings.email,
//                           funValidate: (val) => Validator.validateEmail(val),
//                           isborder: false,
//                           fieldColor: theme.cardColor,
//                           onClickColor: theme.cardColor),
//                       sizeH25(),
//                       simpleButton(
//                           backgroundColor: CustomColors.primaryColor,
//                           onTap: () {
//                             Navigation.pushNamedReplacement(dashboardScreen);
//                           },
//                           prefixIcon: Icon(
//                             Icons.email,
//                             size: 20,
//                             color: theme.splashColor,
//                           ),
//                           prefixIconGap: 5,
//                           title: text(
//                               text: CustomStrings.login_with_email,
//                               fontSize: 18,
//                               fontWeight: 7,
//                               textColor: theme.splashColor)),
//                       sizeH25(),
//                       Row(
//                         children: [
//                           Expanded(
//                             child: Container(
//                               height: 2,
//                               width: double.infinity,
//                               color: theme.cardColor,
//                             ),
//                           ),
//                           sizeW(10),
//                           text(
//                               text: CustomStrings.sign_in_options,
//                               fontSize: 14,
//                               textColor: theme.cardColor),
//                           sizeW(10),
//                           Expanded(
//                             child: Container(
//                               height: 2,
//                               width: double.infinity,
//                               color: theme.cardColor,
//                             ),
//                           ),
//                         ],
//                       ),
//                       sizeH25(),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           LoginOptions(
//                               onTap: () {},
//                               image_url: CustomImages.auth_with_google),
//                           LoginOptions(
//                               onTap: () {},
//                               image_url: getThemeMode(context)
//                                   ? CustomImages.auth_with_apple_light
//                                   : CustomImages.auth_with_apple_dark),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             )),
//             BottomAuthButton(
//               onTap: () {
//                 Navigation.pushNamed(signUpScreen);
//               },
//               title: CustomStrings.no_account,
//               button_title: CustomStrings.sign_up,
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }