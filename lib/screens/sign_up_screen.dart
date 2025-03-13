// import 'package:flutter/material.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// class SignUpScreen extends StatelessWidget
//     with text_with_button, utils, formField {
//   const SignUpScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return SafeArea(
//       child: Scaffold(
//         body: Column(
//           children: [
//             Expanded(
//                 child: Container(
//               width: getScreenWidth(context),
//               color: theme.canvasColor,
//               child: CP(
//                 h: 16,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     AppBarCancel(),
//                     SizedBox(
//                         height: getScreenHeight(context) / 6,
//                         width: getScreenWidth(context),
//                         child: Placeholder()),
//                     sizeH25(),
//                     text(
//                         text: CustomStrings.sign_up_title,
//                         fontSize: 24,
//                         fontWeight: 7,
//                         textColor: theme.cardColor,
//                         textAlign: TextAlign.center),
//                     sizeH25(),
//                     Row(
//                       children: [
//                         Checkbox(
//                           value: false,
//                           onChanged: (val) {},
//                           activeColor: theme.cardColor,
//                         ),
//                         Expanded(
//                           child: text(
//                               text: CustomStrings.offers,
//                               fontSize: 12,
//                               softWrap: true,
//                               textColor: theme.cardColor),
//                         )
//                       ],
//                     ),
//                     sizeH25(),
//                     simpleButton(
//                         backgroundColor: theme.hintColor,
//                         onTap: () {},
//                         prefixIcon: Icon(
//                           Icons.email,
//                           size: 20,
//                           color: theme.splashColor,
//                         ),
//                         prefixIconGap: 5,
//                         title: text(
//                             text: CustomStrings.sign_up_with_email,
//                             fontSize: 18,
//                             fontWeight: 7,
//                             textColor: theme.splashColor)),
//                     sizeH25(),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Container(
//                             height: 2,
//                             width: double.infinity,
//                             color: theme.cardColor,
//                           ),
//                         ),
//                         sizeW(10),
//                         text(
//                             text: CustomStrings.sign_up_options,
//                             fontSize: 14,
//                             textColor: theme.cardColor),
//                         sizeW(10),
//                         Expanded(
//                           child: Container(
//                             height: 2,
//                             width: double.infinity,
//                             color: theme.cardColor,
//                           ),
//                         ),
//                       ],
//                     ),
//                     sizeH25(),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         LoginOptions(
//                             onTap: () {},
//                             image_url: CustomImages.auth_with_google),
//                         LoginOptions(
//                             onTap: () {},
//                             image_url: getThemeMode(context)
//                                 ? CustomImages.auth_with_apple_light
//                                 : CustomImages.auth_with_apple_dark),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             )),
//             BottomAuthButton(
//               onTap: () {
//                 Navigation.pushNamedAndRemoveUntil(signInScreen);
//               },
//               title: CustomStrings.already_have,
//               button_title: CustomStrings.sign_in,
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

//withoutsign

// import 'package:flutter/material.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';

// class SignUpScreen extends StatefulWidget {
//   @override
//   _SignUpScreenState createState() => _SignUpScreenState();
// }

// class _SignUpScreenState extends State<SignUpScreen> {
//   bool receiveOffers = false; // Checkbox state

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
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 const SizedBox(height: 50), // Adjusted space at the top
//                 Center(
//                   child: Image.asset(
//                     CustomImages.app_logo_dark, // App logo
//                     height: 50,
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 Center(
//                   child: Image.asset(
//                     CustomImages.login_asset, // Login asset image
//                     height: 150,
//                   ),
//                 ),
//                 const SizedBox(height: 30),
//                 buildTextField(
//                     "Name", "Enter Full Name", false, textColor, borderColor),
//                 const SizedBox(height: 15),
//                 buildTextField("Email ID", "Enter Email ID", false, textColor,
//                     borderColor),
//                 const SizedBox(height: 15),
//                 buildTextField("Mobile Number", "Enter Mobile Number", false,
//                     textColor, borderColor, TextInputType.phone),
//                 const SizedBox(height: 15),
//                 buildTextField(
//                     "Password", "Enter Password", true, textColor, borderColor),
//                 const SizedBox(height: 10),
//                 Row(
//                   children: [
//                     Checkbox(
//                       value: receiveOffers,
//                       activeColor: Colors.yellow, // Checkbox box color
//                       checkColor: Colors.black, // Checkmark color
//                       onChanged: (value) {
//                         setState(() {
//                           receiveOffers = value!;
//                         });
//                       },
//                     ),
//                     Expanded(
//                       child: Text(
//                         "Send me special offers and learning tips",
//                         style: TextStyle(color: textColor),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 15),
//                 ElevatedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFFFFCD00),
//                     minimumSize:
//                         const Size(double.infinity, 50), // Yellow button color
//                     elevation: 12.0,
//                     padding: const EdgeInsets.symmetric(vertical: 10),
//                     shape:
//                         RoundedRectangleBorder(borderRadius: BorderRadius.zero),
//                     textStyle: const TextStyle(color: Colors.white),
//                   ),
//                   child: const Text(
//                     'Sign Up',
//                     style: TextStyle(
//                         color: Colors.black, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 Row(
//                   children: [
//                     Expanded(
//                         child:
//                             Divider(thickness: 1, color: Colors.grey.shade300)),
//                     const Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 10),
//                       child: Text("Or"),
//                     ),
//                     Expanded(
//                         child:
//                             Divider(thickness: 1, color: Colors.grey.shade300)),
//                   ],
//                 ),

//                 const SizedBox(height: 20),
//                 OutlinedButton.icon(
//                   onPressed: () {},
//                   icon: Image.asset(
//                     CustomImages.auth_with_google,
//                     height: 24, // Adjust size as needed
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
//                     side: BorderSide(
//                         color: isDarkMode ? Colors.white : Colors.black),
//                     padding: const EdgeInsets.symmetric(vertical: 10),
//                     shape:
//                         RoundedRectangleBorder(borderRadius: BorderRadius.zero),
//                     backgroundColor: Colors.transparent,
//                     minimumSize: const Size(double.infinity, 50),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text("Already have an account? "),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.pop(context); // Navigate back to Sign In
//                       },
//                       child: Text(
//                         "Sign In",
//                         style: TextStyle(
//                             fontWeight: FontWeight.bold, color: textColor),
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
//       Color? textColor, Color borderColor,
//       [TextInputType keyboardType = TextInputType.text]) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
//         SizedBox(height: 5),
//         TextField(
//           obscureText: isPassword,
//           keyboardType: keyboardType,
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: TextStyle(color: textColor?.withOpacity(0.6)),
//             border:
//                 OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
//             enabledBorder:
//                 OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
//             focusedBorder:
//                 OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
//             suffixIcon: isPassword ? Icon(Icons.visibility_off) : null,
//           ),
//           style: TextStyle(color: textColor),
//         ),
//       ],
//     );
//   }
// }

//this googlewith signup

// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:udemy_x_ho_growth/screens/dashboard_screen.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';

// class SignUpScreen extends StatefulWidget {
//   @override
//   _SignUpScreenState createState() => _SignUpScreenState();
// }

// class _SignUpScreenState extends State<SignUpScreen> {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   bool _isLoading = false;
//   bool receiveOffers = false; // Checkbox state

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
//           const SnackBar(content: Text('Google Sign-Up Successful')),
//         );

//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const DashboardScreen()),
//         );
//       }
//     } catch (e) {
//       debugPrint("Google Sign-Up Error: ${e.toString()}");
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
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 const SizedBox(height: 50),
//                 Center(
//                   child: Image.asset(
//                     CustomImages.app_logo_dark,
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
//                 buildTextField(
//                     "Name", "Enter Full Name", false, textColor, borderColor),
//                 const SizedBox(height: 15),
//                 buildTextField("Email ID", "Enter Email ID", false, textColor,
//                     borderColor),
//                 const SizedBox(height: 15),
//                 buildTextField("Mobile Number", "Enter Mobile Number", false,
//                     textColor, borderColor, TextInputType.phone),
//                 const SizedBox(height: 15),
//                 buildTextField(
//                     "Password", "Enter Password", true, textColor, borderColor),
//                 const SizedBox(height: 15),
//                 buildTextField("Confirm Password", "Enter Password", true,
//                     textColor, borderColor),
//                 const SizedBox(height: 10),
//                 Row(
//                   children: [
//                     Checkbox(
//                       value: receiveOffers,
//                       activeColor: Colors.yellow,
//                       checkColor: Colors.black,
//                       onChanged: (value) {
//                         setState(() {
//                           receiveOffers = value!;
//                         });
//                       },
//                     ),
//                     Expanded(
//                       child: Text(
//                         "Send me special offers and learning tips",
//                         style: TextStyle(color: textColor),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 15),
//                 ElevatedButton(
//                   onPressed: () {
//                     // TODO: Implement sign-up logic
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFFFFCD00),
//                     minimumSize: const Size(double.infinity, 50),
//                     elevation: 12.0,
//                     padding: const EdgeInsets.symmetric(vertical: 10),
//                     shape:
//                         RoundedRectangleBorder(borderRadius: BorderRadius.zero),
//                     textStyle: const TextStyle(color: Colors.white),
//                   ),
//                   child: _isLoading
//                       ? const CircularProgressIndicator(color: Colors.black)
//                       : const Text(
//                           'Sign Up',
//                           style: TextStyle(
//                               color: Colors.black, fontWeight: FontWeight.bold),
//                         ),
//                 ),
//                 const SizedBox(height: 20),
//                 Row(
//                   children: [
//                     Expanded(
//                         child:
//                             Divider(thickness: 1, color: Colors.grey.shade300)),
//                     const Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 10),
//                       child: Text("Or"),
//                     ),
//                     Expanded(
//                         child:
//                             Divider(thickness: 1, color: Colors.grey.shade300)),
//                   ],
//                 ),
//                 const SizedBox(height: 20),
//                 OutlinedButton.icon(
//                   onPressed: signInWithGoogle,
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
//                     side: BorderSide(
//                         color: isDarkMode ? Colors.white : Colors.black),
//                     padding: const EdgeInsets.symmetric(vertical: 10),
//                     shape:
//                         RoundedRectangleBorder(borderRadius: BorderRadius.zero),
//                     backgroundColor: Colors.transparent,
//                     minimumSize: const Size(double.infinity, 50),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text("Already have an account? "),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.pop(context);
//                       },
//                       child: Text(
//                         "Sign In",
//                         style: TextStyle(
//                             fontWeight: FontWeight.bold, color: textColor),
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
//       Color? textColor, Color borderColor,
//       [TextInputType keyboardType = TextInputType.text]) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
//         const SizedBox(height: 5),
//         TextField(
//           obscureText: isPassword,
//           keyboardType: keyboardType,
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: TextStyle(color: textColor?.withOpacity(0.6)),
//             border:
//                 OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
//             enabledBorder:
//                 OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
//             focusedBorder:
//                 OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
//             suffixIcon: isPassword ? const Icon(Icons.visibility_off) : null,
//           ),
//           style: TextStyle(color: textColor),
//         ),
//       ],
//     );
//   }
// }

//only register
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/Ho-Growth-Profile/ho_growth_profile_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/Ho-Growth-Profile/ho_growth_profile_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/social-Login/socail_login_state.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/social-Login/social_login_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/social-Login/social_login_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_sign_up/user_signup_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_sign_up/user_signup_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_sign_up/user_signup_state.dart';
import 'package:udemy_x_ho_growth/repository/ho_growth_repo.dart';
import 'package:udemy_x_ho_growth/screens/OtpVerificationScreen.dart';
import 'package:udemy_x_ho_growth/screens/dashboard_screen.dart';
import 'package:udemy_x_ho_growth/utilities/PackageConstants.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';
import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';

class SignUpScreen extends StatefulWidget {
  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool receiveOffers = false;
  bool _isLoading = false;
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
      context.read<SocialLoginBloc>().add(
            SendGoogleApiData(
              emailId: googleUser.email,
              name: googleUser.displayName?.trim() ?? "Unknown User",
              signInType: "GOOGLE",
            ),
          );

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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.textTheme.bodyLarge?.color;
    final isDarkMode = theme.brightness == Brightness.dark;
    final borderColor = isDarkMode ? Colors.white : Colors.black;

    return BlocConsumer<UserSignupBloc, UserSignupState>(
      listener: (context, state) {
        if (state is UserSignupLoadingState) {
          CommonLoader.showLoader();
          printDebug(">>> SIGNUP LOADING...");
        } else if (state is UserSignupErrorState) {
          CommonLoader.dismissLoader();
          toast(state.errorMessage);
        } else if (state is UserSignupSuccessState) {
          printDebug(">>> SIGNUP SUCCESS");

          CommonSharedPreferences.setUserTempToken(
              state.userSignupModel.signupUser!.access_token);
          printDebug(">>> TOKEN ${CommonSharedPreferences.getUserTempToken()}");

          Repository.updateData(useTempToken: true);

          CommonLoader.dismissLoader();
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => OtpVerificationScreen(
                email: emailController.text,
              ),
            ),
          );
          //social-login
          BlocConsumer<SocialLoginBloc, SocialLoginState>(
            listener: (context, state) {
              debugPrint("Bloc State Changed: $state");

              if (state is SocialLoginLoading) {
                debugPrint(">>>Social Login is in progress...");
              } else if (state is SocialLoginError) {
                debugPrint(">>>Social Login Failed: ${state.errorMessage}");

                toast(state.errorMessage);
              } else if (state is SocialLoginSuccess) {
                debugPrint(">>>Social Login Successful!");

                CommonSharedPreferences.setUserToken(
                    state.googleSignInModel.googleUser!.accessToken);
                debugPrint(
                    ">>> TOKEN ${CommonSharedPreferences.getUserToken()}");

                Repository.updateData();

                // context
                //     .read<HoGrowthProfileBloc>()
                //     .add(HoGrowthProfileLoadEvent());

                // Navigate to Dashboard on success
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => DashboardScreen()),
                );
              }
            },
            builder: (context, state) {
              debugPrint("Current Bloc State: $state");
              return const SizedBox.shrink();
            },
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: theme.canvasColor,
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 50),
                Image.asset(CustomImages.app_logo_dark, height: 50),
                const SizedBox(height: 20),
                Image.asset(CustomImages.login_asset, height: 150),
                const SizedBox(height: 30),
                buildTextField(
                    "Name", nameController, false, textColor, borderColor),
                const SizedBox(height: 15),
                buildTextField(
                    "Email ID", emailController, false, textColor, borderColor),
                const SizedBox(height: 15),
                buildTextField("Mobile No", mobileController, false, textColor,
                    borderColor),
                const SizedBox(height: 15),
                buildTextField("Password", passwordController, true, textColor,
                    borderColor),
                const SizedBox(height: 15),
                buildTextField("Confirm Password", confirmPasswordController,
                    true, textColor, borderColor),
                const SizedBox(height: 15),
                Row(
                  children: [
                    Checkbox(
                      value: receiveOffers,
                      activeColor: Colors.yellow,
                      checkColor: Colors.black,
                      onChanged: (value) =>
                          setState(() => receiveOffers = value!),
                    ),
                    Expanded(
                      child: Text("Send me special offers and learning tips",
                          style: TextStyle(color: textColor)),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {
                    BlocProvider.of<UserSignupBloc>(context).add(
                      UserSignupSubmitEvent(
                        name: nameController.text,
                        email: emailController.text,
                        password: passwordController.text,
                        mobileNo: mobileController.text,
                        confirmPassword: confirmPasswordController.text,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFCD00),
                    minimumSize: const Size(double.infinity, 50),
                    elevation: 12.0,
                    shape:
                        RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                  ),
                  child: state is UserSignupLoadingState
                      ? const CircularProgressIndicator(color: Colors.black)
                      : const Text(
                          'Sign Up',
                          style: TextStyle(
                              color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                        child:
                            Divider(thickness: 1, color: Colors.grey.shade300)),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text("Or"),
                    ),
                    Expanded(
                        child:
                            Divider(thickness: 1, color: Colors.grey.shade300)),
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
                    side: BorderSide(
                        color: isDarkMode ? Colors.white : Colors.black),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape:
                        RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                    backgroundColor: Colors.transparent,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an account? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Sign In",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: textColor),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildTextField(String label, TextEditingController controller,
      bool isPassword, Color? textColor, Color borderColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          obscureText: isPassword,
          decoration: InputDecoration(
            hintText: "Enter $label",
            hintStyle: TextStyle(color: textColor?.withOpacity(0.6)),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor, width: 2),
            ),
          ),
          style: TextStyle(color: textColor),
        ),
      ],
    );
  }
}
