// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user-change-password/change_password_bloc.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user-change-password/chnage-password_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user-change-password/chnage-password_state.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// class VerificationPasswordScreen extends StatefulWidget {
//   @override
//   _VerificationPasswordScreenState createState() =>
//       _VerificationPasswordScreenState();
// }

// class _VerificationPasswordScreenState
//     extends State<VerificationPasswordScreen> {
//   final TextEditingController newPasswordController = TextEditingController();
//   final TextEditingController confirmPasswordController =
//       TextEditingController();
//   final TextEditingController otpController = TextEditingController();

//   get confirmNewPassword => null;

//   void onSave() {
//     String otp = otpController.text.trim();
//     String newPassword = newPasswordController.text.trim();
//     String confirmPassword = confirmPasswordController.text.trim();

//     if (otp.isEmpty || newPassword.isEmpty || confirmPassword.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please fill all fields")),
//       );
//       return;
//     }

//     if (newPassword != confirmPassword) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Passwords do not match")),
//       );
//       return;
//     }

//     context.read<ChangePasswordBloc>().add(
//           SubmitChangePasswordData(
//               otp: otp,
//               newPassword: newPassword,
//               confirmNewPassword: confirmPassword),
//         );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDarkMode = Theme.of(context).brightness == Brightness.dark;
//     final backgroundColor = isDarkMode ? Colors.black : Colors.white;
//     final textColor = isDarkMode ? Colors.white : Colors.black;
//     final borderColor = isDarkMode ? Colors.white54 : Colors.grey;
//     final buttonColor = const Color(0XFFFFCD00);

//     return SafeArea(
//       child: Scaffold(
//         appBar: AppBar(
//           backgroundColor: backgroundColor,
//           elevation: 0,
//           leading: IconButton(
//             onPressed: () => Navigator.pop(context),
//             icon: Icon(Icons.arrow_back, color: textColor),
//           ),
//         ),
//         backgroundColor: backgroundColor,
//         body: BlocConsumer<ChangePasswordBloc, ChangePasswordState>(
//           listener: (context, state) {
//             if (state is ChangePasswordLoadingState) {
//               CommonLoader.showLoader();
//             } else if (state is ChangePasswordErrorState) {
//               CommonLoader.dismissLoader();
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text(state.errorMessage)),
//               );
//             } else if (state is ChangePasswordSuccessState) {
//               CommonLoader.dismissLoader();
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text("OTP Verified Successfully!")),
//               );

//               // Navigate to Account Screen instead of SignInScreen
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (context) => AccountScreen()),
//               );
//             }
//           },
//           builder: (context, state) {
//             return SingleChildScrollView(
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Center(
//                     child: Column(
//                       children: [
//                         Image.asset(
//                           CustomImages.verify_asset,
//                           height: 150,
//                         ),
//                         const SizedBox(height: 15),
//                         Text(
//                           "Verification",
//                           style: TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold,
//                             color: textColor,
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         Text(
//                           "Enter the 6-digit code sent to your email",
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: textColor.withOpacity(0.7),
//                           ),
//                           textAlign: TextAlign.center,
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   buildTextField("Enter OTP", "Enter 6-digit code", false,
//                       textColor, borderColor, otpController,
//                       keyboardType: TextInputType.number),
//                   const SizedBox(height: 15),
//                   const SizedBox(height: 20),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: OutlinedButton(
//                           onPressed: () => Navigator.pop(context),
//                           style: OutlinedButton.styleFrom(
//                             padding: const EdgeInsets.symmetric(vertical: 15),
//                             side: BorderSide(color: textColor),
//                             foregroundColor: textColor,
//                           ),
//                           child: const Text("Cancel"),
//                         ),
//                       ),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: ElevatedButton(
//                           onPressed: onSave,
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: buttonColor,
//                             foregroundColor: Colors.black,
//                           ),
//                           child: const Text("Continue"),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 20),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   Widget buildTextField(String label, String hint, bool isPassword,
//       Color textColor, Color borderColor, TextEditingController controller,
//       {TextInputType keyboardType = TextInputType.text}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label,
//             style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
//         const SizedBox(height: 5),
//         TextField(
//           controller: controller,
//           obscureText: isPassword,
//           keyboardType: keyboardType,
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: TextStyle(color: textColor.withOpacity(0.6)),
//             border:
//                 OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
//             enabledBorder:
//                 OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
//             focusedBorder:
//                 OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
//           ),
//           style: TextStyle(color: textColor),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user-change-password/change_password_bloc.dart';

import 'package:udemy_x_ho_growth/controllers/bloc/user-change-password/chnage-password_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user-change-password/chnage-password_state.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class VerificationPasswordScreen extends StatefulWidget {
  final String newPassword;
  final String confirmNewPassword;

  VerificationPasswordScreen({
    required this.newPassword,
    required this.confirmNewPassword,
  });

  @override
  _VerificationPasswordScreenState createState() =>
      _VerificationPasswordScreenState();
}

class _VerificationPasswordScreenState
    extends State<VerificationPasswordScreen> {
  final TextEditingController otpController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    newPasswordController.text = widget.newPassword;
    confirmPasswordController.text = widget.confirmNewPassword;
  }

  void onSave() {
    String otp = otpController.text.trim();
    String newPassword = newPasswordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    if (otp.isEmpty || newPassword.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    if (newPassword != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }

    context.read<ChangePasswordBloc>().add(
          SubmitChangePasswordData(
              otp: otp,
              newPassword: newPassword,
              confirmNewPassword: confirmPassword),
        );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDarkMode ? Colors.black : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black;
    final borderColor = isDarkMode ? Colors.white54 : Colors.grey;
    final buttonColor = const Color(0XFFFFCD00);

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: backgroundColor,
          elevation: 0,
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back, color: textColor),
          ),
        ),
        backgroundColor: backgroundColor,
        body: BlocConsumer<ChangePasswordBloc, ChangePasswordState>(
          listener: (context, state) {
            if (state is ChangePasswordLoadingState) {
              CommonLoader.showLoader();
            } else if (state is ChangePasswordErrorState) {
              CommonLoader.dismissLoader();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage)),
              );
            } else if (state is ChangePasswordSuccessState) {
              CommonLoader.dismissLoader();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("OTP Verified Successfully!")),
              );

              // Navigate to Account Screen instead of SignInScreen
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => AccountScreen()),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Column(
                      children: [
                        Image.asset(
                          CustomImages.verify_asset,
                          height: 150,
                        ),
                        const SizedBox(height: 15),
                        Text(
                          "Verification",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Enter the 6-digit code sent to your email",
                          style: TextStyle(
                            fontSize: 14,
                            color: textColor.withOpacity(0.7),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  buildTextField("Enter OTP", "Enter 6-digit code", false,
                      textColor, borderColor, otpController,
                      keyboardType: TextInputType.number),
                  const SizedBox(height: 15),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            side: BorderSide(color: textColor),
                            foregroundColor: textColor,
                          ),
                          child: const Text("Cancel"),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: onSave,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: buttonColor,
                            foregroundColor: Colors.black,
                          ),
                          child: const Text("Continue"),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget buildTextField(String label, String hint, bool isPassword,
      Color textColor, Color borderColor, TextEditingController controller,
      {TextInputType keyboardType = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          obscureText: isPassword,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: textColor.withOpacity(0.6)),
            border:
                OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
            enabledBorder:
                OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
            focusedBorder:
                OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
          ),
          style: TextStyle(color: textColor),
        ),
      ],
    );
  }
}
