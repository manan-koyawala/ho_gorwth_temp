// import 'package:udemy_x_ho_growth/utilities/package_export.dart';
// import 'package:udemy_x_ho_growth/widgets/detailed_screen/course_content.dart';

// class ChangePasswordScreen extends StatelessWidget
//     with text_with_button, utils, formField {
//   ChangePasswordScreen({super.key});

//   final formKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: theme.canvasColor,
//         body: Column(
//           children: [
//             CustomAppBar(
//               showBack: true,
//               title: CustomStrings.change_password,
//             ),
//             sizeH(15),
//             Expanded(
//               child: SingleChildScrollView(
//                 child: CP(
//                   h: 16,
//                   child: Column(
//                     children: [
//                       Form(
//                           key: formKey,
//                           child: Column(
//                             children: [
//                               TextFieldTitle(
//                                 label: CustomStrings.new_pwd,
//                               ),
//                               textFormField(
//                                 context: context,
//                                 hintText: CustomStrings.enter_new_pwd,
//                                 funValidate: (val) =>
//                                     Validator.fieldRequired(val),
//                                 isborder: false,
//                                 fieldColor: theme.cardColor,
//                                 onClickColor: theme.cardColor,
//                                 initialValue: '',
//                               ),
//                               sizeH25(),
//                               TextFieldTitle(
//                                 label: CustomStrings.new_confirm,
//                               ),
//                               textFormField(
//                                 context: context,
//                                 hintText: CustomStrings.enter_new_confirm,
//                                 funValidate: (val) =>
//                                     Validator.fieldRequired(val),
//                                 isborder: false,
//                                 fieldColor: theme.cardColor,
//                                 onClickColor: theme.cardColor,
//                                 initialValue: '',
//                               ),
//                             ],
//                           )),
//                       sizeH25(),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 16, vertical: 10),
//                         width: getScreenWidth(context),
//                         decoration: BoxDecoration(
//                           color: theme.brightness == Brightness.light
//                               ? Colors.grey.shade200
//                               : CustomColors.greyDark,
//                           borderRadius: radius(20),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             text(
//                                 text: CustomStrings.password_rules_title,
//                                 fontSize: 20,
//                                 textColor: theme.cardColor),
//                             sizeH10(),
//                             text(
//                                 text: CustomStrings.password_rules_body,
//                                 fontSize: 16,
//                                 textColor: theme.cardColor),
//                             sizeH25(),
//                             CourseContent(
//                                 iconSize: 8,
//                                 icon: Icons.circle,
//                                 label: CustomStrings.rule_1),
//                             sizeH10(),
//                             CourseContent(
//                                 iconSize: 8,
//                                 icon: Icons.circle,
//                                 label: CustomStrings.rule_2),
//                             sizeH10(),
//                             CourseContent(
//                                 iconSize: 8,
//                                 icon: Icons.circle,
//                                 label: CustomStrings.rule_3),
//                             sizeH10(),
//                             CourseContent(
//                                 iconSize: 8,
//                                 icon: Icons.circle,
//                                 label: CustomStrings.rule_4),
//                             sizeH25(),
//                           ],
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             CP(
//               v: 16,
//               h: 16,
//               child: ThemeButton(
//                 onTap: () {
//                   if (formKey.currentState!.validate()) {}
//                 },
//                 label: CustomStrings.send_otp,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//otp send

// import 'package:udemy_x_ho_growth/controllers/bloc/send-Email-Otp/send_email_otp_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/send-Email-Otp/send_email_otp_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/send-Email-Otp/send_email_otp_state.dart';
// import 'package:udemy_x_ho_growth/screens/varification_password_screen.dart';
// import 'package:udemy_x_ho_growth/screens/verification_screen.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';
// import 'package:udemy_x_ho_growth/widgets/detailed_screen/course_content.dart';

// class ChangePasswordScreen extends StatelessWidget
//     with text_with_button, utils, formField {
//   ChangePasswordScreen({super.key});

//   final formKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: theme.canvasColor,
//         body: Column(
//           children: [
//             CustomAppBar(
//               showBack: true,
//               title: CustomStrings.change_password,
//             ),
//             sizeH(15),
//             Expanded(
//               child: SingleChildScrollView(
//                 child: CP(
//                   h: 16,
//                   child: Column(
//                     children: [
//                       Form(
//                         key: formKey,
//                         child: Column(
//                           children: [
//                             TextFieldTitle(label: CustomStrings.new_pwd),
//                             textFormField(
//                               context: context,
//                               hintText: CustomStrings.enter_new_pwd,
//                               funValidate: (val) =>
//                                   Validator.fieldRequired(val),
//                               isborder: false,
//                               fieldColor: theme.cardColor,
//                               onClickColor: theme.cardColor,
//                               initialValue: '',
//                             ),
//                             sizeH25(),
//                             TextFieldTitle(label: CustomStrings.new_confirm),
//                             textFormField(
//                               context: context,
//                               hintText: CustomStrings.enter_new_confirm,
//                               funValidate: (val) =>
//                                   Validator.fieldRequired(val),
//                               isborder: false,
//                               fieldColor: theme.cardColor,
//                               onClickColor: theme.cardColor,
//                               initialValue: '',
//                             ),
//                           ],
//                         ),
//                       ),
//                       sizeH25(),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 16, vertical: 10),
//                         width: getScreenWidth(context),
//                         decoration: BoxDecoration(
//                           color: theme.brightness == Brightness.light
//                               ? Colors.grey.shade200
//                               : CustomColors.greyDark,
//                           borderRadius: radius(20),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             text(
//                                 text: CustomStrings.password_rules_title,
//                                 fontSize: 20,
//                                 textColor: theme.cardColor),
//                             sizeH10(),
//                             text(
//                                 text: CustomStrings.password_rules_body,
//                                 fontSize: 16,
//                                 textColor: theme.cardColor),
//                             sizeH25(),
//                             CourseContent(
//                                 iconSize: 8,
//                                 icon: Icons.circle,
//                                 label: CustomStrings.rule_1),
//                             sizeH10(),
//                             CourseContent(
//                                 iconSize: 8,
//                                 icon: Icons.circle,
//                                 label: CustomStrings.rule_2),
//                             sizeH10(),
//                             CourseContent(
//                                 iconSize: 8,
//                                 icon: Icons.circle,
//                                 label: CustomStrings.rule_3),
//                             sizeH10(),
//                             CourseContent(
//                                 iconSize: 8,
//                                 icon: Icons.circle,
//                                 label: CustomStrings.rule_4),
//                             sizeH25(),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             CP(
//               v: 16,
//               h: 16,
//               child: BlocConsumer<SendEmailOtpBloc, SendEmailOtpState>(
//                 listener: (context, state) {
//                   if (state is SendEmailOtpLoadingState) {
//                     CommonLoader.showLoader();
//                     printDebug(">>> LOADING...");
//                   } else if (state is SendEmailOtpErrorState) {
//                     CommonLoader.dismissLoader();
//                     toast(state.errorMessage);
//                   } else if (state is SendEmailOtpSuccessState) {
//                     CommonLoader.dismissLoader();

//                     if (state.sendEmailOtpModel.sendEmailOtp != null) {
//                       CommonSharedPreferences.setUserToken(
//                           state.sendEmailOtpModel.sendEmailOtp!);
//                       printDebug(
//                           ">>> TOKEN ${CommonSharedPreferences.getUserToken()}");
//                       Repository.updateData(useTempToken: true);

//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (context) => VerificationPasswordScreen()),
//                       );
//                     } else {
//                       toast("Failed to retrieve access token.");
//                       printDebug(
//                           ">>> SEND EMAIL OTP ERROR: Access token is null.");
//                     }
//                   }
//                 },
//                 builder: (context, state) {
//                   return ThemeButton(
//                     onTap: () {
//                       if (formKey.currentState!.validate()) {
//                         context.read<SendEmailOtpBloc>().add(
//                               SendEmailOtpSubmitEvent(
//                                   email: "user@example.com"),
//                             );
//                       }
//                     },
//                     label: CustomStrings.send_otp,
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:udemy_x_ho_growth/controllers/bloc/send-Email-Otp/send_email_otp_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/send-Email-Otp/send_email_otp_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/send-Email-Otp/send_email_otp_state.dart';
// import 'package:udemy_x_ho_growth/screens/varification_password_screen.dart';

// import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// class ChangePasswordScreen extends StatelessWidget {
//   ChangePasswordScreen({super.key});

//   final formKey = GlobalKey<FormState>();
//   final TextEditingController newPasswordController = TextEditingController();
//   final TextEditingController confirmPasswordController =
//       TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: theme.canvasColor,
//         body: Column(
//           children: [
//             CustomAppBar(
//               showBack: true,
//               title: CustomStrings.change_password,
//             ),
//             SizedBox(height: 15), // Fixed sizeH()
//             Expanded(
//               child: SingleChildScrollView(
//                 child: CP(
//                   h: 16,
//                   child: Column(
//                     children: [
//                       Form(
//                         key: formKey,
//                         child: Column(
//                           children: [
//                             TextFieldTitle(label: CustomStrings.new_pwd),
//                             textFormField(
//                               // Ensure this function is defined in utilities
//                               context: context,
//                               controller: newPasswordController,
//                               hintText: CustomStrings.enter_new_pwd,
//                               funValidate: (val) =>
//                                   Validator.fieldRequired(val),
//                               isborder: false,
//                               fieldColor: theme.cardColor,
//                               onClickColor: theme.cardColor,
//                             ),
//                             SizedBox(height: 25), // Fixed sizeH25()
//                             TextFieldTitle(label: CustomStrings.new_confirm),
//                             textFormField(
//                               context: context,
//                               controller: confirmPasswordController,
//                               hintText: CustomStrings.enter_new_confirm,
//                               funValidate: (val) =>
//                                   Validator.fieldRequired(val),
//                               isborder: false,
//                               fieldColor: theme.cardColor,
//                               onClickColor: theme.cardColor,
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 25), // Fixed sizeH25()
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             CP(
//               v: 16,
//               h: 16,
//               child: BlocConsumer<SendEmailOtpBloc, SendEmailOtpState>(
//                 listener: (context, state) {
//                   if (state is SendEmailOtpLoadingState) {
//                     CommonLoader.showLoader();
//                   } else if (state is SendEmailOtpErrorState) {
//                     CommonLoader.dismissLoader();
//                     toast(state.errorMessage);
//                   } else if (state is SendEmailOtpSuccessState) {
//                     CommonLoader.dismissLoader();
//                     if (state.sendEmailOtpModel.sendEmailOtp != null) {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => VerificationPasswordScreen(
//                             newPassword: newPasswordController.text.trim(),
//                             confirmNewPassword:
//                                 confirmPasswordController.text.trim(),
//                           ),
//                         ),
//                       );
//                     } else {
//                       toast("Failed to retrieve access token.");
//                     }
//                   }
//                 },
//                 builder: (context, state) {
//                   return ThemeButton(
//                     onTap: () {
//                       if (formKey.currentState!.validate()) {
//                         context.read<SendEmailOtpBloc>().add(
//                               SendEmailOtpSubmitEvent(
//                                   email: "user@example.com"),
//                             );
//                       }
//                     },
//                     label: CustomStrings.send_otp,
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// Widget textFormField({
//   required BuildContext context,
//   required TextEditingController controller,
//   required String hintText,
//   required String? Function(String?) funValidate,
//   required bool isborder,
//   required Color fieldColor,
//   required Color onClickColor,
// }) {
//   return TextFormField(
//     controller: controller,
//     decoration: InputDecoration(
//       hintText: hintText,
//       filled: true,
//       fillColor: fieldColor,
//       border: isborder ? OutlineInputBorder() : InputBorder.none,
//     ),
//     validator: funValidate,
//   );
// }

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/send-Email-Otp/send_email_otp_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/send-Email-Otp/send_email_otp_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/send-Email-Otp/send_email_otp_state.dart';
import 'package:udemy_x_ho_growth/screens/varification_password_screen.dart';

import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/widgets/detailed_screen/course_content.dart';

class ChangePasswordScreen extends StatelessWidget
    with text_with_button, utils, formField {
  ChangePasswordScreen({super.key});

  final formKey = GlobalKey<FormState>();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: Column(
          children: [
            CustomAppBar(
              showBack: true,
              title: CustomStrings.change_password,
            ),
            sizeH(15),
            Expanded(
              child: SingleChildScrollView(
                child: CP(
                  h: 16,
                  child: Column(
                    children: [
                      Form(
                        key: formKey,
                        child: Column(
                          children: [
                            TextFieldTitle(label: CustomStrings.new_pwd),
                            textFormField(
                              context: context,
                              controller: newPasswordController,
                              hintText: CustomStrings.enter_new_pwd,
                              funValidate: (val) =>
                                  Validator.fieldRequired(val),
                              isborder: false,
                              fieldColor: theme.cardColor,
                              onClickColor: theme.cardColor,
                              initialValue: '',
                            ),
                            sizeH25(),
                            TextFieldTitle(label: CustomStrings.new_confirm),
                            textFormField(
                              context: context,
                              controller: confirmPasswordController,
                              hintText: CustomStrings.enter_new_confirm,
                              funValidate: (val) =>
                                  Validator.fieldRequired(val),
                              isborder: false,
                              fieldColor: theme.cardColor,
                              onClickColor: theme.cardColor,
                              initialValue: '',
                            ),
                          ],
                        ),
                      ),
                      sizeH25(),
                      // Password Rules Section
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        width: getScreenWidth(context),
                        decoration: BoxDecoration(
                          color: theme.brightness == Brightness.light
                              ? Colors.grey.shade200
                              : CustomColors.greyDark,
                          borderRadius: radius(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            text(
                                text: CustomStrings.password_rules_title,
                                fontSize: 20,
                                textColor: theme.cardColor),
                            sizeH10(),
                            text(
                                text: CustomStrings.password_rules_body,
                                fontSize: 16,
                                textColor: theme.cardColor),
                            sizeH25(),
                            CourseContent(
                                iconSize: 8,
                                icon: Icons.circle,
                                label: CustomStrings.rule_1),
                            sizeH10(),
                            CourseContent(
                                iconSize: 8,
                                icon: Icons.circle,
                                label: CustomStrings.rule_2),
                            sizeH10(),
                            CourseContent(
                                iconSize: 8,
                                icon: Icons.circle,
                                label: CustomStrings.rule_3),
                            sizeH10(),
                            CourseContent(
                                iconSize: 8,
                                icon: Icons.circle,
                                label: CustomStrings.rule_4),
                            sizeH25(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // BlocConsumer for OTP Submission
            CP(
              v: 16,
              h: 16,
              child: BlocConsumer<SendEmailOtpBloc, SendEmailOtpState>(
                listener: (context, state) {
                  if (state is SendEmailOtpLoadingState) {
                    CommonLoader.showLoader();
                  } else if (state is SendEmailOtpErrorState) {
                    CommonLoader.dismissLoader();
                    toast(state.errorMessage);
                  } else if (state is SendEmailOtpSuccessState) {
                    CommonLoader.dismissLoader();
                    if (state.sendEmailOtpModel.sendEmailOtp != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => VerificationPasswordScreen(
                            newPassword: newPasswordController.text.trim(),
                            confirmNewPassword:
                                confirmPasswordController.text.trim(),
                          ),
                        ),
                      );
                    } else {
                      toast("Failed to retrieve access token.");
                    }
                  }
                },
                builder: (context, state) {
                  return ThemeButton(
                    onTap: () {
                      if (formKey.currentState!.validate()) {
                        context.read<SendEmailOtpBloc>().add(
                              SendEmailOtpSubmitEvent(
                                  email: "user@example.com"),
                            );
                      }
                    },
                    label: CustomStrings.send_otp,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
