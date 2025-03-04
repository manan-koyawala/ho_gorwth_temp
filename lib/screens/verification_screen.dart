// import 'package:flutter/material.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Verification',
//       theme: ThemeData.light(),
//       darkTheme: ThemeData.dark(),
//       themeMode: ThemeMode.system,
//       home: VerificationScreen(),
//     );
//   }
// }

// class VerificationScreen extends StatefulWidget {
//   @override
//   _VerificationScreenState createState() => _VerificationScreenState();
// }

// class _VerificationScreenState extends State<VerificationScreen> {
//   final TextEditingController newPasswordController = TextEditingController();
//   final TextEditingController confirmPasswordController =
//       TextEditingController();
//   final TextEditingController otpController = TextEditingController();

//   void onSave() {
//     String otp = otpController.text;
//     String newPassword = newPasswordController.text;
//     String confirmPassword = confirmPasswordController.text;

//     if (otp.isEmpty || newPassword.isEmpty || confirmPassword.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Please fill all fields")),
//       );
//       return;
//     }

//     if (newPassword != confirmPassword) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Passwords do not match")),
//       );
//       return;
//     }

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Verification Successful!")),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDarkMode = Theme.of(context).brightness == Brightness.dark;
//     final backgroundColor = isDarkMode ? Colors.black : Colors.white;
//     final textColor = isDarkMode ? Colors.white : Colors.black;
//     final borderColor = isDarkMode ? Colors.white54 : Colors.grey;
//     final buttonColor = Color(0XFFFFCD00);

//     return SafeArea(
//       child: Scaffold(
//         appBar: AppBar(
//           backgroundColor: backgroundColor,
//           elevation: 0,
//           leading: IconButton(
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             icon: Icon(Icons.arrow_back, color: textColor),
//           ),
//         ),
//         backgroundColor: backgroundColor,
//         resizeToAvoidBottomInset: true, // Fix for keyboard overflow
//         body: SingleChildScrollView(
//           // Wrap content in scrollable view
//           child: Padding(
//             padding: const EdgeInsets.all(20.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(height: 10),
//                 Center(
//                   child: Column(
//                     children: [
//                       Image.asset(
//                         CustomImages.verify_asset, // Corrected usage
//                         height: 150, // Adjusted the size properly
//                       ),
//                       SizedBox(height: 15),
//                       Text(
//                         "Verification",
//                         style: TextStyle(
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                           color: textColor,
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       Text(
//                         "Enter the 6-digit code sent to your email",
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: textColor.withOpacity(0.7),
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 15),
//                 buildTextField("New Password", "Enter New Password", true,
//                     textColor, borderColor, newPasswordController),
//                 SizedBox(height: 15),
//                 buildTextField("Confirm Password", "Confirm New Password", true,
//                     textColor, borderColor, confirmPasswordController),
//                 SizedBox(height: 15),
//                 buildTextField("Enter OTP", "Enter 6-digit code", false,
//                     textColor, borderColor, otpController,
//                     keyboardType: TextInputType.number),
//                 SizedBox(height: 15),
//                 Center(
//                   child: Text(
//                     "Please wait 78s before requesting another code",
//                     style: TextStyle(
//                         fontSize: 12, color: textColor.withOpacity(0.6)),
//                   ),
//                 ),
//                 SizedBox(height: 15),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: OutlinedButton(
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                         style: OutlinedButton.styleFrom(
//                           padding: EdgeInsets.symmetric(vertical: 15),
//                           side: BorderSide(color: textColor),
//                           foregroundColor: textColor,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.zero),
//                         ),
//                         child: Text("Cancel"),
//                       ),
//                     ),
//                     SizedBox(width: 10),
//                     Expanded(
//                       child: ElevatedButton(
//                         onPressed: onSave,
//                         style: ElevatedButton.styleFrom(
//                           minimumSize: Size(double.infinity, 50),
//                           backgroundColor: buttonColor,
//                           foregroundColor: Colors.black,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.zero),
//                         ),
//                         child: Text("Continue"),
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 20), // Extra space at bottom to prevent cutoff
//               ],
//             ),
//           ),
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
//         SizedBox(height: 5),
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

//working code
// import 'package:flutter/material.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';

// class VerificationScreen extends StatefulWidget {
//   @override
//   _VerificationScreenState createState() => _VerificationScreenState();
// }

// class _VerificationScreenState extends State<VerificationScreen> {
//   final TextEditingController newPasswordController = TextEditingController();
//   final TextEditingController confirmPasswordController =
//       TextEditingController();
//   final TextEditingController otpController = TextEditingController();

//   int _secondsRemaining = 78;
//   bool _isResendEnabled = false;

//   @override
//   void initState() {
//     super.initState();
//     startCountdown();
//   }

//   void startCountdown() {
//     Future.delayed(Duration(seconds: 1), () {
//       if (mounted) {
//         setState(() {
//           if (_secondsRemaining > 0) {
//             _secondsRemaining--;
//             startCountdown();
//           } else {
//             _isResendEnabled = true;
//           }
//         });
//       }
//     });
//   }

//   void onSave() {
//     String otp = otpController.text.trim();
//     String newPassword = newPasswordController.text.trim();
//     String confirmPassword = confirmPasswordController.text.trim();

//     if (otp.isEmpty || newPassword.isEmpty || confirmPassword.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Please fill all fields")),
//       );
//       return;
//     }

//     if (newPassword != confirmPassword) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Passwords do not match")),
//       );
//       return;
//     }

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Verification Successful!")),
//     );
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
//         backgroundColor: backgroundColor,
//         appBar: AppBar(
//           backgroundColor: backgroundColor,
//           elevation: 0,
//           leading: IconButton(
//             onPressed: () => Navigator.pop(context),
//             icon: Icon(Icons.arrow_back, color: textColor),
//           ),
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 10),

//               // 🔹 Centered Verification Image
//               Center(
//                 child: Column(
//                   children: [
//                     Center(
//                       child: Image.asset(
//                         CustomImages.verify_asset,
//                         height: 150,
//                         errorBuilder: (context, error, stackTrace) {
//                           return Text("Image not found",
//                               style: TextStyle(color: Colors.red));
//                         },
//                       ),
//                     ),
//                     const SizedBox(height: 15),
//                     Text(
//                       "Verification",
//                       style: TextStyle(
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                           color: textColor),
//                     ),
//                     const SizedBox(height: 10),
//                     Text(
//                       "Enter the 6-digit code sent to your email",
//                       style: TextStyle(
//                           fontSize: 14, color: textColor.withOpacity(0.7)),
//                       textAlign: TextAlign.center,
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // 🔹 Input Fields
//               buildTextField("New Password", "Enter New Password", true,
//                   textColor, borderColor, newPasswordController),
//               const SizedBox(height: 15),
//               buildTextField("Confirm Password", "Confirm New Password", true,
//                   textColor, borderColor, confirmPasswordController),
//               const SizedBox(height: 15),
//               buildTextField("Enter OTP", "Enter 6-digit code", false,
//                   textColor, borderColor, otpController,
//                   keyboardType: TextInputType.number),

//               const SizedBox(height: 15),

//               // 🔹 Countdown Timer for Resend OTP
//               Center(
//                 child: Text(
//                   _isResendEnabled
//                       ? "Resend OTP"
//                       : "Please wait $_secondsRemaining s before requesting another code",
//                   style: TextStyle(
//                       fontSize: 12, color: textColor.withOpacity(0.6)),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // 🔹 Buttons (Cancel & Continue)
//               Row(
//                 children: [
//                   Expanded(
//                     child: OutlinedButton(
//                       onPressed: () => Navigator.pop(context),
//                       style: OutlinedButton.styleFrom(
//                         padding: const EdgeInsets.symmetric(vertical: 15),
//                         side: BorderSide(color: textColor),
//                         foregroundColor: textColor,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.zero),
//                       ),
//                       child: const Text("Cancel"),
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: ElevatedButton(
//                       onPressed: onSave,
//                       style: ElevatedButton.styleFrom(
//                         minimumSize: const Size(double.infinity, 50),
//                         backgroundColor: buttonColor,
//                         foregroundColor: Colors.black,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.zero),
//                       ),
//                       child: const Text("Continue"),
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   /// 🔹 Custom Input Field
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
//             contentPadding:
//                 const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
//             border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//                 borderSide: BorderSide(color: borderColor)),
//             enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//                 borderSide: BorderSide(color: borderColor)),
//             focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//                 borderSide: BorderSide(color: borderColor)),
//           ),
//           style: TextStyle(color: textColor),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:udemy_x_ho_growth/screens/sign_in_screen.dart';
import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';

class VerificationScreen extends StatefulWidget {
  @override
  _VerificationScreenState createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController otpController = TextEditingController();

  int _secondsRemaining = 78;
  bool _isResendEnabled = false;

  @override
  void initState() {
    super.initState();
    startCountdown();
  }

  void startCountdown() {
    Future.delayed(Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          if (_secondsRemaining > 0) {
            _secondsRemaining--;
            startCountdown();
          } else {
            _isResendEnabled = true;
          }
        });
      }
    });
  }

  void onSave() {
    String otp = otpController.text.trim();
    String newPassword = newPasswordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    if (otp.isEmpty || newPassword.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    if (newPassword != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }

    // If successful, navigate to the login screen
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Verification Successful!")),
    );

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => SignInScreen()),
        );
      }
    });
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
        backgroundColor: backgroundColor,
        appBar: AppBar(
          backgroundColor: backgroundColor,
          elevation: 0,
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back, color: textColor),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              // 🔹 Centered Verification Image
              Center(
                child: Column(
                  children: [
                    Center(
                      child: Image.asset(
                        CustomImages.verify_asset,
                        height: 150,
                        errorBuilder: (context, error, stackTrace) {
                          return Text("Image not found",
                              style: TextStyle(color: Colors.red));
                        },
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      "Verification",
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: textColor),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Enter the 6-digit code sent to your email",
                      style: TextStyle(
                          fontSize: 14, color: textColor.withOpacity(0.7)),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Input Fields
              buildTextField("New Password", "Enter New Password", true,
                  textColor, borderColor, newPasswordController),
              const SizedBox(height: 15),
              buildTextField("Confirm Password", "Confirm New Password", true,
                  textColor, borderColor, confirmPasswordController),
              const SizedBox(height: 15),
              buildTextField("Enter OTP", "Enter 6-digit code", false,
                  textColor, borderColor, otpController,
                  keyboardType: TextInputType.number),

              const SizedBox(height: 15),

              // 🔹 Countdown Timer for Resend OTP
              Center(
                child: Text(
                  _isResendEnabled
                      ? "Resend OTP"
                      : "Please wait $_secondsRemaining s before requesting another code",
                  style: TextStyle(
                      fontSize: 12, color: textColor.withOpacity(0.6)),
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Buttons (Cancel & Continue)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        side: BorderSide(color: textColor),
                        foregroundColor: textColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero),
                      ),
                      child: const Text("Cancel"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onSave,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        backgroundColor: buttonColor,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero),
                      ),
                      child: const Text("Continue"),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 Custom Input Field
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
            contentPadding:
                const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: borderColor)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: borderColor)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: borderColor)),
          ),
          style: TextStyle(color: textColor),
        ),
      ],
    );
  }
}
