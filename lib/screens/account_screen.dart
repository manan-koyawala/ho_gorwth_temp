import 'package:firebase_auth/firebase_auth.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';
import 'package:udemy_x_ho_growth/controllers/cubit/theme_cubit.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';
// import 'package:udemy_x_ho_growth/controllers/cubit/theme_cubit.dart';

// class AccountScreen extends StatelessWidget with text_with_button, utils {
//   const AccountScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     double temp = getScreenHeight(context) / 7;
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: theme.canvasColor,
//         body: Column(
//           children: [
//             CP(
//               h: 16,
//               child: CustomAppBar(
//                 title: CustomStrings.account,
//               ),
//             ),
//             Expanded(
//               child: CustomScroll(
//                 child: Column(
//                   children: [
//                     sizeH25(),
//                     AccountImage(
//                       height: temp,
//                       showEditIcon: false,
//                     ),
//                     sizeH25(),
//                     text(
//                       text: "Manan Koyawala",
//                       fontSize: 20,
//                       textColor: theme.cardColor,
//                       maxLines: 1,
//                     ),
//                     sizeH10(),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Image.asset(
//                           CustomImages.auth_with_google,
//                           height: 24,
//                         ),
//                         sizeW10(),
//                         text(
//                           text: "manankoyawala.jainam@gmail.com",
//                           fontSize: 16,
//                           textColor: theme.focusColor,
//                           overflow: TextOverflow.ellipsis,
//                           maxLines: 1,
//                         ),
//                       ],
//                     ),
//                     sizeH(30),
//                     inkWell(
//                       onTap: () {},
//                       child: text(
//                         text: CustomStrings.become_an_instructor,
//                         fontSize: 18,
//                         textColor: theme.hintColor,
//                         fontWeight: 7,
//                       ),
//                     ),
//                     sizeH25(),
//                     AccountTile(label: CustomStrings.account_settings),
//                     SubAccountTile(
//                         onTap: () {
//                           Navigation.pushNamed(myProfileScreen);
//                         },
//                         label: CustomStrings.my_profile),
//                     SubAccountTile(
//                         onTap: () {
//                           Navigation.pushNamed(changePasswordScreen);
//                         },
//                         label: CustomStrings.change_password),
//                     SubAccountTile(
//                         onTap: () {
//                           Navigation.pushNamed(paymentHistoryScreen);
//                         },
//                         label: CustomStrings.payment_history),
//                     sizeH10(),
//                     AccountTile(label: CustomStrings.appereance),
//                     SubAccountTile(
//                         onTap: () {
//                           showThemeDialog(context);
//                         },
//                         label: CustomStrings.theme),
//                     sizeH10(),
//                     AccountTile(label: CustomStrings.help_and_support),
//                     SubAccountTile(
//                         onTap: () {
//                           Navigation.pushNamed(aboutHoGrowthScreen);
//                         },
//                         label: CustomStrings.about_ho_growth),
//                     SubAccountTile(onTap: () {}, label: CustomStrings.faq),
//                     SubAccountTile(
//                         onTap: () {}, label: CustomStrings.share_app),
//                     sizeH25(),
//                     inkWell(
//                       onTap: () {},
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(
//                             Icons.logout,
//                             color: theme.hintColor,
//                           ),
//                           sizeW10(),
//                           text(
//                               text: CustomStrings.sign_out,
//                               fontSize: 18,
//                               textColor: theme.hintColor,
//                               fontWeight: 7),
//                         ],
//                       ),
//                     ),
//                     sizeH25(),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   showThemeDialog(BuildContext context) {
//     final theme = Theme.of(context);
//     return showDialog<void>(
//       context: context,
//       barrierDismissible: true, // user must tap button!
//       builder: (navigatorContext) {
//         return ClipRRect(
//           borderRadius: BorderRadius.circular(20),
//           child: AlertDialog(
//             backgroundColor: theme.canvasColor,
//             shape: RoundedRectangleBorder(
//               side: BorderSide(
//                 color: theme.cardColor,
//               ),
//               borderRadius: BorderRadius.all(Radius.circular(10)),
//             ),
//             // <-- SEE HERE
//             title: text(
//                 text: "Change theme", fontSize: 20, textColor: theme.cardColor),
//             content: SingleChildScrollView(
//               child: BlocBuilder<ThemeCubit, AppTheme>(
//                 builder: (context, state) {
//                   return ListBody(
//                     children: [
//                       inkWell(
//                           onTap: () {
//                             Navigation.pop();
//                             context.read<ThemeCubit>().setLightTheme();
//                           },
//                           child: Row(
//                             children: [
//                               Icon(Icons.light),
//                               sizeW10(),
//                               text(
//                                   text: "Light theme",
//                                   fontSize: 16,
//                                   textColor: theme.cardColor),
//                               sizeW10(),
//                               state == AppTheme.light
//                                   ? Icon(
//                                       Icons.check_circle,
//                                       color: theme.hintColor,
//                                     )
//                                   : Container(),
//                             ],
//                           )),
//                       sizeH10(),
//                       inkWell(
//                           onTap: () {
//                             Navigation.pop();
//                             context.read<ThemeCubit>().setDarkTheme();
//                           },
//                           child: Row(
//                             children: [
//                               Icon(Icons.dark_mode),
//                               sizeW10(),
//                               text(
//                                   text: "Dark theme",
//                                   fontSize: 16,
//                                   textColor: theme.cardColor),
//                               sizeW10(),
//                               state == AppTheme.dark
//                                   ? Icon(
//                                       Icons.check_circle,
//                                       color: theme.hintColor,
//                                     )
//                                   : Container(),
//                             ],
//                           )),
//                       sizeH10(),
//                       inkWell(
//                           onTap: () {
//                             Navigation.pop();
//                             context.read<ThemeCubit>().setSystemTheme();
//                           },
//                           child: Row(
//                             children: [
//                               Icon(Icons.settings),
//                               sizeW10(),
//                               text(
//                                   text: "System default",
//                                   fontSize: 16,
//                                   textColor: theme.cardColor),
//                               sizeW10(),
//                               state == AppTheme.system
//                                   ? Icon(
//                                       Icons.check_circle,
//                                       color: theme.hintColor,
//                                     )
//                                   : Container(),
//                             ],
//                           )),
//                     ],
//                   );
//                 },
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

class AccountScreen extends StatefulWidget with text_with_button, utils {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen>
    with text_with_button, utils {
  /// Function to sign out the user from Firebase Auth
  Future<void> _signOut(BuildContext context) async {
    try {
      await FirebaseAuth.instance.signOut();

      // Get theme brightness
      final isDarkMode = Theme.of(context).brightness == Brightness.dark;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Logged out successfully",
            style: TextStyle(
                color: isDarkMode ? Colors.white : Colors.black), // Text color
          ),
          backgroundColor:
              isDarkMode ? Colors.black : Colors.white, // Background color
        ),
      );
      // * reset the access token
      CommonLogic.onLogout();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SignInScreen()),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Logout failed: ${e.toString()}",
            style:
                const TextStyle(color: Colors.white), // Always white for errors
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void initState() {
    printDebug(">>> ${CommonSharedPreferences.getUserGender()}");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    double temp = getScreenHeight(context) / 7;
    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: Column(
          children: [
            CP(
              h: 16,
              child: CustomAppBar(
                title: CustomStrings.account,
              ),
            ),
            Expanded(
              child: CustomScroll(
                child: Column(
                  children: [
                    sizeH25(),
                    AccountImage(
                      height: temp,
                      showEditIcon: false,
                    ),
                    sizeH25(),
                    text(
                      text: CommonSharedPreferences.getUserName(),
                      fontSize: 20,
                      textColor: theme.cardColor,
                      maxLines: 1,
                    ),
                    sizeH10(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          CustomImages.auth_with_google,
                          height: 24,
                        ),
                        sizeW10(),
                        text(
                          text: CommonSharedPreferences.getUserEmail(),
                          fontSize: 16,
                          textColor: theme.focusColor,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ],
                    ),
                    sizeH(30),
                    inkWell(
                      onTap: () {},
                      child: text(
                        text: CustomStrings.become_an_instructor,
                        fontSize: 18,
                        textColor: theme.hintColor,
                        fontWeight: 7,
                      ),
                    ),
                    sizeH25(),
                    AccountTile(label: CustomStrings.account_settings),
                    SubAccountTile(
                        onTap: () {
                          Navigation.pushNamed(myProfileScreen);
                        },
                        label: CustomStrings.my_profile),
                    SubAccountTile(
                        onTap: () {
                          Navigation.pushNamed(changePasswordScreen);
                        },
                        label: CustomStrings.change_password),
                    SubAccountTile(
                        onTap: () {
                          Navigation.pushNamed(paymentHistoryScreen);
                        },
                        label: CustomStrings.payment_history),
                    sizeH10(),
                    AccountTile(label: CustomStrings.appereance),
                    SubAccountTile(
                        onTap: () {
                          showThemeDialog(context);
                        },
                        label: CustomStrings.theme),
                    sizeH10(),
                    AccountTile(label: CustomStrings.help_and_support),
                    SubAccountTile(
                        onTap: () {
                          Navigation.pushNamed(aboutHoGrowthScreen);
                        },
                        label: CustomStrings.about_ho_growth),
                    SubAccountTile(onTap: () {}, label: CustomStrings.faq),
                    SubAccountTile(
                        onTap: () {}, label: CustomStrings.share_app),
                    sizeH25(),
                    inkWell(
                      onTap: () {
                        _signOut(context);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.logout,
                            color: theme.hintColor,
                          ),
                          sizeW10(),
                          text(
                            text: CustomStrings.sign_out,
                            fontSize: 18,
                            textColor: theme.hintColor,
                            fontWeight: 7,
                          ),
                        ],
                      ),
                    ),
                    sizeH25(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  showThemeDialog(BuildContext context) {
    final theme = Theme.of(context);
    return showDialog<void>(
      context: context,
      barrierDismissible: true, // user must tap button!
      builder: (navigatorContext) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: AlertDialog(
            backgroundColor: theme.canvasColor,
            shape: RoundedRectangleBorder(
              side: BorderSide(
                color: theme.cardColor,
              ),
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            // <-- SEE HERE
            title: text(
                text: "Change theme", fontSize: 20, textColor: theme.cardColor),
            content: SingleChildScrollView(
              child: BlocBuilder<ThemeCubit, AppTheme>(
                builder: (context, state) {
                  return ListBody(
                    children: [
                      inkWell(
                          onTap: () {
                            Navigation.pop();
                            context.read<ThemeCubit>().setLightTheme();
                          },
                          child: Row(
                            children: [
                              Icon(Icons.light),
                              sizeW10(),
                              text(
                                  text: "Light theme",
                                  fontSize: 16,
                                  textColor: theme.cardColor),
                              sizeW10(),
                              state == AppTheme.light
                                  ? Icon(
                                      Icons.check_circle,
                                      color: theme.hintColor,
                                    )
                                  : Container(),
                            ],
                          )),
                      sizeH10(),
                      inkWell(
                          onTap: () {
                            Navigation.pop();
                            context.read<ThemeCubit>().setDarkTheme();
                          },
                          child: Row(
                            children: [
                              Icon(Icons.dark_mode),
                              sizeW10(),
                              text(
                                  text: "Dark theme",
                                  fontSize: 16,
                                  textColor: theme.cardColor),
                              sizeW10(),
                              state == AppTheme.dark
                                  ? Icon(
                                      Icons.check_circle,
                                      color: theme.hintColor,
                                    )
                                  : Container(),
                            ],
                          )),
                      sizeH10(),
                      inkWell(
                          onTap: () {
                            Navigation.pop();
                            context.read<ThemeCubit>().setSystemTheme();
                          },
                          child: Row(
                            children: [
                              Icon(Icons.settings),
                              sizeW10(),
                              text(
                                  text: "System default",
                                  fontSize: 16,
                                  textColor: theme.cardColor),
                              sizeW10(),
                              state == AppTheme.system
                                  ? Icon(
                                      Icons.check_circle,
                                      color: theme.hintColor,
                                    )
                                  : Container(),
                            ],
                          )),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
